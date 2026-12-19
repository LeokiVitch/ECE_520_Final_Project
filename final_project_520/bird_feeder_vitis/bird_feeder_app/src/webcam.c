/* Zybo Z7-10 webcam recorder for Vitis 2023.2 Standalone and xilffs.
 * Camera: USB 32e6:9221, connected directly to J11 (JP2 fitted, JP1 open).
 * Video: 640 x 360 MJPEG. Microphone: 48 kHz mono PCM, 16 bits.
 * Files: CLIP0001.AVI, CLIP0002.AVI, ... on SD0.
 * Press q in the Zybo UART terminal to close the current file and stop.
 * Link .bss into PS DDR. Load over JTAG with processing-system initialization.
 */
#include <stdbool.h>
#include <stddef.h>
#include <stdint.h>
#include <stdio.h>
#include <string.h>

#include "ff.h"
#include "xil_cache.h"
#include "xil_io.h"
#include "xparameters.h"
#include "xil_printf.h"

/* Recorder settings. */
#define CLIP_SECONDS 15u
#define RECORD_AUDIO 1                /* Set to 0 for video-only clips. */
#define FRAME_WIDTH 640u
#define FRAME_HEIGHT 360u
#define CAMERA_FPS 30u                 /* The camera advertises 30 fps for this mode. */
#define JPEG_MAX (512u * 1024u)
#define MAX_CLIP_FRAMES (CLIP_SECONDS * (CAMERA_FPS + 2u) + 8u)
#define STREAM_IDLE_TIMEOUT_MS 5000u
#define SD_RESERVE_BYTES (64u * 1024u)   /* Leave room for finalization. */

/* Use the generated ARM clock when available. The fallback is the Digilent
 * Zybo Z7-10 preset's actual CPU clock. Override RECORDER_CPU_CLOCK_HZ if the
 * design uses a custom clock and the BSP does not publish it.
 */
#ifndef RECORDER_CPU_CLOCK_HZ
#if defined(XPAR_CPU_CORE_CLOCK_FREQ_HZ)
#define RECORDER_CPU_CLOCK_HZ XPAR_CPU_CORE_CLOCK_FREQ_HZ
#elif defined(XPAR_CPU_CORTEXA9_CORE_CLOCK_FREQ_HZ)
#define RECORDER_CPU_CLOCK_HZ XPAR_CPU_CORTEXA9_CORE_CLOCK_FREQ_HZ
#elif defined(XPAR_CPU_CORTEXA9_0_CPU_CLK_FREQ_HZ)
#define RECORDER_CPU_CLOCK_HZ XPAR_CPU_CORTEXA9_0_CPU_CLK_FREQ_HZ
#else
#define RECORDER_CPU_CLOCK_HZ 666666687u
#endif
#endif

/* Zynq Cortex-A9 global timer (UG585). With prescaler zero, its counter
 * advances at half the ARM CPU clock.
 */
#define GLOBAL_TIMER_LOW 0xF8F00200u
#define GLOBAL_TIMER_HIGH 0xF8F00204u
#define GLOBAL_TIMER_CONTROL 0xF8F00208u
#define GLOBAL_TIMER_ENABLE 1u

/* Zynq-7000 USB0 (UG585) and Zybo Z7 PS peripherals. */
#define USB0_BASE 0xE0002000u
#define GPIO_BASE 0xE000A000u
#define UART1_BASE 0xE0001000u
#define USB_COMMAND 0x140u
#define USB_STATUS 0x144u
#define USB_INTERRUPT_ENABLE 0x148u
#define USB_FRAME_INDEX 0x14Cu
#define USB_PERIODIC_BASE 0x154u
#define USB_ASYNC_BASE 0x158u
#define USB_ULPI_VIEW 0x170u
#define USB_PORT 0x184u
#define USB_MODE 0x1A8u

#define CMD_RUN (1u << 0)
#define CMD_RESET (1u << 1)
#define CMD_PERIODIC (1u << 4)
#define CMD_ASYNC (1u << 5)
#define STS_HOST_ERROR (1u << 4)
#define STS_HALTED (1u << 12)
#define STS_PERIODIC (1u << 14)
#define STS_ASYNC (1u << 15)
#define PORT_CONNECTED (1u << 0)
#define PORT_ENABLED (1u << 2)
#define PORT_RESET (1u << 8)
#define PORT_POWER (1u << 12)
#define PORT_CHANGE_BITS ((1u << 1) | (1u << 3) | (1u << 5))
#define PORT_SPEED_MASK (3u << 26)
#define PORT_HIGH_SPEED (2u << 26)
#define PORT_ULPI (2u << 30)

#define LINK_END 1u
#define LINK_QH 2u
#define QTD_ACTIVE (1u << 7)
#define QTD_ERROR_MASK 0x7Cu
#define ITD_ACTIVE (1u << 31)
#define ITD_ERROR_MASK (7u << 28)
#define FRAME_LIST_COUNT 1024u
#define MICROFRAMES 8u
#define SLOT_BYTES 3072u
#define ISO_FRAME_BYTES (MICROFRAMES * SLOT_BYTES)
#define CAMERA_ADDRESS 1u
#define CAMERA_INTERFACE 1u
#define CAMERA_ENDPOINT 2u
#define MIC_STREAM_INTERFACE 3u
#define MIC_CONTROL_INTERFACE 2u
#define MIC_FEATURE_UNIT 5u
#define MIC_ENDPOINT 0x85u
#define MIC_MAX_PACKET 104u
#define MIC_DMA_SLOT_BYTES 128u
#define MIC_RATE 48000u
#define MIC_SAMPLE_BYTES 2u
#define MIC_BYTES_PER_SECOND (MIC_RATE * MIC_SAMPLE_BYTES)
#define MIC_NOMINAL_PACKET (MIC_BYTES_PER_SECOND / 1000u)
#define AUDIO_CHUNK_MS 100u
#define AUDIO_CHUNK_BYTES (MIC_NOMINAL_PACKET * AUDIO_CHUNK_MS)
#define MAX_AUDIO_CHUNKS \
    (((CLIP_SECONDS * 1000u + STREAM_IDLE_TIMEOUT_MS) * MIC_MAX_PACKET) / AUDIO_CHUNK_BYTES + 2u)
#define MAX_CLIP_CHUNKS (MAX_CLIP_FRAMES + MAX_AUDIO_CHUNKS)
#define PROBE_CONTROL 0x0100u
#define COMMIT_CONTROL 0x0200u
#define AVI_VIDEO_HEADER_BYTES 224u
#define AVI_AUDIO_STREAM_BYTES 100u
#define AVI_MAX_HEADER_BYTES (AVI_VIDEO_HEADER_BYTES + AVI_AUDIO_STREAM_BYTES)

/* qTDs, queue head, iTDs, and buffers use DDR identity addresses. Keep the
 * data cache disabled while USB DMA is active so the CPU sees completions.
 */
typedef struct {
    uint32_t next;
    uint32_t alternate;
    volatile uint32_t token;
    uint32_t page[5];
} Qtd;

typedef struct {
    uint32_t horizontal;
    uint32_t characteristics;
    uint32_t capabilities;
    uint32_t current;
    Qtd overlay;
    uint32_t padding[4];
} Qh;

typedef struct {
    uint32_t next;
    volatile uint32_t transaction[MICROFRAMES];
    uint32_t page[7];
} Itd;

static Qh async_head __attribute__((aligned(64)));
static Qtd control_qtd[3] __attribute__((aligned(32)));
static uint8_t setup_packet[8] __attribute__((aligned(32)));
static uint8_t control_data[256] __attribute__((aligned(32)));
static uint32_t periodic_list[FRAME_LIST_COUNT] __attribute__((aligned(4096)));
static Itd iso_td[FRAME_LIST_COUNT] __attribute__((aligned(64)));
static uint8_t iso_data[FRAME_LIST_COUNT][ISO_FRAME_BYTES] __attribute__((aligned(4096)));
static Itd mic_td[FRAME_LIST_COUNT] __attribute__((aligned(64)));
static uint8_t mic_data[FRAME_LIST_COUNT][MIC_DMA_SLOT_BYTES] __attribute__((aligned(4096)));
static uint32_t iso_transaction[MICROFRAMES];

static FATFS filesystem;
static uint64_t cluster_bytes;
static unsigned next_clip_number = 1;
static bool usb_running;
static bool audio_active;
static bool first_mic_packet;

static struct {
    FIL file;
    char path[20];
    uint32_t frame_count;
    uint32_t chunk_count;
    uint32_t audio_samples;
    uint32_t audio_pending;
    uint32_t max_jpeg;
    uint32_t first_frame_ms;
    uint32_t last_frame_ms;
    uint32_t movi_end;
    uint32_t header_bytes;
    uint64_t budget;
    bool open;
} clip;

static uint8_t avi_index[8u + 16u * MAX_CLIP_CHUNKS];
static uint8_t jpeg_chunk[8u + JPEG_MAX + 1u] __attribute__((aligned(32)));
static uint8_t audio_chunk[8u + AUDIO_CHUNK_BYTES + MIC_MAX_PACKET]
    __attribute__((aligned(32)));
static size_t jpeg_bytes;
static int current_fid = -1;
static bool skip_fid;
static uint32_t total_frames;
static uint32_t iso_payloads;
static uint32_t iso_errors;

typedef enum { RECORDING, CARD_FULL, STOPPED, SD_ERROR } RecordResult;

static void memory_barrier(void)
{
    __asm__ volatile("dsb sy" ::: "memory");
}

static uint32_t usb_read(unsigned offset)
{
    return Xil_In32(USB0_BASE + offset);
}

static void usb_write(unsigned offset, uint32_t value)
{
    Xil_Out32(USB0_BASE + offset, value);
}

static uint32_t milliseconds(void)
{
    uint32_t high;
    uint32_t low;
    do {
        high = Xil_In32(GLOBAL_TIMER_HIGH);
        low = Xil_In32(GLOBAL_TIMER_LOW);
    } while (high != Xil_In32(GLOBAL_TIMER_HIGH));

    const uint64_t ticks = ((uint64_t)high << 32) | low;
    return (uint32_t)(ticks / (RECORDER_CPU_CLOCK_HZ / 2000u));
}

static void delay_ms(uint32_t duration)
{
    const uint32_t start = milliseconds();
    while (milliseconds() - start < duration) { }
}

static bool wait_bits(unsigned reg, uint32_t mask, uint32_t expected,
                      uint32_t timeout_ms)
{
    const uint32_t start = milliseconds();
    do {
        if ((usb_read(reg) & mask) == expected) {
            return true;
        }
    } while (milliseconds() - start < timeout_ms);
    return false;
}

static void set16(uint8_t *p, uint16_t value)
{
    p[0] = (uint8_t)value;
    p[1] = (uint8_t)(value >> 8);
}

static void set32(uint8_t *p, uint32_t value)
{
    set16(p, (uint16_t)value);
    set16(p + 2, (uint16_t)(value >> 16));
}

static uint32_t get32(const uint8_t *p)
{
    return (uint32_t)p[0] | ((uint32_t)p[1] << 8) |
           ((uint32_t)p[2] << 16) | ((uint32_t)p[3] << 24);
}

static uint32_t physical(const void *address)
{
    return (uint32_t)(uintptr_t)address;
}

static void port_bits(uint32_t clear, uint32_t set)
{
    usb_write(USB_PORT, (usb_read(USB_PORT) & ~(PORT_CHANGE_BITS | clear)) | set);
}

static void reset_phy(void)
{
    /* The Zybo board preset assigns USB0 PHY reset to MIO46 (bank 1 bit 14).
     * The GPIO mask write changes only that pin.
     */
    const uint32_t pin = 1u << 14;
    Xil_Out32(GPIO_BASE + 0x08u, (0xFFFFu ^ pin) << 16);
    Xil_Out32(GPIO_BASE + 0x244u, Xil_In32(GPIO_BASE + 0x244u) | pin);
    Xil_Out32(GPIO_BASE + 0x248u, Xil_In32(GPIO_BASE + 0x248u) | pin);
    delay_ms(10);
    Xil_Out32(GPIO_BASE + 0x08u, ((0xFFFFu ^ pin) << 16) | pin);
    delay_ms(20);
}

static bool ulpi_write(uint8_t address, uint8_t value)
{
    const uint32_t wake = 1u << 31;
    const uint32_t run = 1u << 30;
    const uint32_t write = 1u << 29;
    usb_write(USB_ULPI_VIEW, wake | write);
    if (!wait_bits(USB_ULPI_VIEW, wake, 0, 100)) {
        return false;
    }
    usb_write(USB_ULPI_VIEW, run | write | ((uint32_t)address << 16) | value);
    return wait_bits(USB_ULPI_VIEW, run, 0, 100);
}

static bool host_start(void)
{
    reset_phy();
    const bool was_host = (usb_read(USB_MODE) & 3u) == 3u;
    usb_write(USB_COMMAND, 0);
    if (was_host && !wait_bits(USB_STATUS, STS_HALTED, STS_HALTED, 100)) {
        xil_printf("USB: controller would not halt\r\n");
        return false;
    }
    usb_write(USB_COMMAND, CMD_RESET);
    if (!wait_bits(USB_COMMAND, CMD_RESET, 0, 200)) {
        xil_printf("USB: controller reset timed out\r\n");
        return false;
    }
    usb_write(USB_MODE, 3u); /* Host, little endian. */
    port_bits((3u << 30) | (1u << 25) | (1u << 24), PORT_ULPI | PORT_POWER);
    /* OTG control SET alias: drive VBUS through the USB3320's board switch,
     * and enable the two host pull-downs (ULPI bits 6, 5, 2, 1).
     */
    if (!ulpi_write(0x0Bu, 0x66u)) {
        xil_printf("USB: ULPI PHY did not answer\r\n");
        return false;
    }
    usb_write(USB_INTERRUPT_ENABLE, 0);
    usb_write(USB_STATUS, 0x3Fu);
    usb_write(USB_COMMAND, CMD_RUN);
    usb_running = true;
    if (!wait_bits(USB_PORT, PORT_CONNECTED, PORT_CONNECTED, 5000)) {
        xil_printf("USB: camera not detected on J11. Check JP2 and power.\r\n");
        return false;
    }
    delay_ms(100);
    port_bits(PORT_ENABLED, PORT_RESET);
    delay_ms(60);
    port_bits(PORT_RESET, 0);
    if (!wait_bits(USB_PORT, PORT_ENABLED | PORT_SPEED_MASK,
                   PORT_ENABLED | PORT_HIGH_SPEED, 250)) {
        xil_printf("USB: could not enable a high speed camera\r\n");
        return false;
    }
    delay_ms(20);
    return true;
}

static void init_qtd(Qtd *td, uint32_t next, uint32_t alternate,
                     unsigned pid, unsigned bytes, bool data1, const void *buffer)
{
    memset(td, 0, sizeof(*td));
    td->next = next;
    td->alternate = alternate;
    td->page[0] = physical(buffer);
    const uint32_t first_page = td->page[0] & ~0xFFFu;
    for (unsigned page = 1; page < 5; ++page) {
        td->page[page] = first_page + page * 4096u;
    }
    td->token = ((uint32_t)data1 << 31) | ((uint32_t)bytes << 16) |
                (3u << 10) | ((uint32_t)pid << 8) | QTD_ACTIVE;
}

/* Synchronous high speed EP0. Returns actual data size or -1. */
static int control(uint8_t device_address, uint8_t type, uint8_t request,
                   uint16_t value, uint16_t index, void *data, uint16_t length)
{
    if (length > sizeof(control_data)) {
        return -1;
    }
    const bool input = (type & 0x80u) != 0;
    setup_packet[0] = type;
    setup_packet[1] = request;
    set16(setup_packet + 2, value);
    set16(setup_packet + 4, index);
    set16(setup_packet + 6, length);

    if (!input && length != 0) {
        memcpy(control_data, data, length);
    }
    const uint32_t status_td = physical(&control_qtd[2]);
    init_qtd(&control_qtd[0], length ? physical(&control_qtd[1]) : status_td,
             LINK_END, 2, sizeof(setup_packet), false, setup_packet);
    if (length != 0) {
        init_qtd(&control_qtd[1], status_td, status_td, input ? 1u : 0u,
                 length, true, control_data);
    }
    init_qtd(&control_qtd[2], LINK_END, LINK_END, input ? 0u : 1u, 0, true, NULL);

    memset(&async_head, 0, sizeof(async_head));
    async_head.horizontal = physical(&async_head) | LINK_QH;
    async_head.characteristics = device_address | (2u << 12) | (1u << 14) |
                                 (1u << 15) | (64u << 16) | (4u << 28);
    async_head.capabilities = 1u << 30;
    async_head.overlay.next = physical(&control_qtd[0]);
    async_head.overlay.alternate = LINK_END;
    memory_barrier();
    usb_write(USB_ASYNC_BASE, physical(&async_head));
    usb_write(USB_COMMAND, usb_read(USB_COMMAND) | CMD_ASYNC);

    const uint32_t start = milliseconds();
    bool ok = false;
    do {
        memory_barrier();
        const uint32_t setup_token = control_qtd[0].token;
        const uint32_t data_token = length ? control_qtd[1].token : 0;
        const uint32_t status_token = control_qtd[2].token;
        if (((setup_token | data_token | status_token) & QTD_ERROR_MASK) ||
            (usb_read(USB_STATUS) & STS_HOST_ERROR) ||
            !(usb_read(USB_PORT) & PORT_CONNECTED)) {
            break;
        }
        if (!(status_token & QTD_ACTIVE)) {
            ok = true;
            break;
        }
    } while (milliseconds() - start < 1000);

    usb_write(USB_COMMAND, usb_read(USB_COMMAND) & ~CMD_ASYNC);
    if (!wait_bits(USB_STATUS, STS_ASYNC, 0, 100) || !ok) {
        return -1;
    }
    memory_barrier();
    const unsigned remaining = length ? ((control_qtd[1].token >> 16) & 0x7FFFu) : 0;
    if (remaining > length) {
        return -1;
    }
    const unsigned actual = length - remaining;
    if (input && actual != 0) {
        memcpy(data, control_data, actual);
    }
    return (int)actual;
}

static bool camera_configure(unsigned *max_packet, unsigned *transactions)
{
    uint8_t descriptor[18];
    if (control(0, 0x80, 6, 0x0100, 0, descriptor, sizeof(descriptor)) != 18) {
        xil_printf("USB: device descriptor request failed\r\n");
        return false;
    }
    if (descriptor[7] != 64 || descriptor[8] != 0xE6 || descriptor[9] != 0x32 ||
        descriptor[10] != 0x21 || descriptor[11] != 0x92) {
        xil_printf("USB: attached device is not the expected 32E6:9221 webcam\r\n");
        return false;
    }
    if (control(0, 0, 5, CAMERA_ADDRESS, 0, NULL, 0) < 0) {
        xil_printf("USB: SET_ADDRESS failed\r\n");
        return false;
    }
    delay_ms(10);
    if (control(CAMERA_ADDRESS, 0, 9, 1, 0, NULL, 0) < 0) {
        xil_printf("USB: SET_CONFIGURATION failed\r\n");
        return false;
    }
    xil_printf("USB: webcam 32E6:9221 enumerated at high speed\r\n");

    uint16_t probe_length = 48; /* UVC 1.5 control block. */
    uint8_t length_reply[2];
    if (control(CAMERA_ADDRESS, 0xA1, 0x85, PROBE_CONTROL,
                CAMERA_INTERFACE, length_reply, sizeof(length_reply)) == 2) {
        const uint16_t reported = (uint16_t)(length_reply[0] | (length_reply[1] << 8));
        if (reported == 26 || reported == 34 || reported == 48) {
            probe_length = reported;
        }
    }
    uint8_t probe[48] = {0};
    /* MJPEG format 1, frame 5, interval 333333 x 100 ns. */
    probe[0] = 1;
    probe[2] = 1;
    probe[3] = 5;
    set32(probe + 4, 333333);
    if (control(CAMERA_ADDRESS, 0x21, 1, PROBE_CONTROL,
                CAMERA_INTERFACE, probe, probe_length) != probe_length ||
        control(CAMERA_ADDRESS, 0xA1, 0x81, PROBE_CONTROL,
                CAMERA_INTERFACE, probe, probe_length) != probe_length) {
        xil_printf("USB: UVC Probe failed (%d-byte control)\r\n", (int)probe_length);
        return false;
    }
    if (probe[2] != 1 || probe[3] != 5) {
        xil_printf("USB: camera declined MJPEG format 1, frame 5\r\n");
        return false;
    }

    /* Interface 1's six wMaxPacketSize values from this camera's report. */
    static const uint16_t sizes[] = {0x1400, 0x1370, 0x0C00, 0x0B20, 0x0400, 0x0200};
    const uint32_t payload = get32(probe + 22);
    unsigned alt = sizeof(sizes) / sizeof(sizes[0]);
    while (alt > 0) {
        *max_packet = sizes[alt - 1] & 0x7FFu;
        *transactions = 1u + ((sizes[alt - 1] >> 11) & 3u);
        if (payload != 0 && *max_packet * *transactions >= payload) {
            break;
        }
        --alt;
    }
    if (alt == 0) {
        xil_printf("USB: unsupported payload size %d\r\n", (int)payload);
        return false;
    }
    if (control(CAMERA_ADDRESS, 0x21, 1, COMMIT_CONTROL,
                CAMERA_INTERFACE, probe, probe_length) != probe_length ||
        control(CAMERA_ADDRESS, 0x01, 0x0B, (uint16_t)alt,
                CAMERA_INTERFACE, NULL, 0) < 0) {
        xil_printf("USB: UVC Commit or SET_INTERFACE failed\r\n");
        return false;
    }
    xil_printf("USB: MJPEG 640x360, endpoint 0x82, alt %d, payload %d\r\n",
               (int)alt, (int)payload);
    return true;
}

static bool microphone_configure(void)
{
    if (control(CAMERA_ADDRESS, 0x01, 0x0B, 1,
                MIC_STREAM_INTERFACE, NULL, 0) < 0) {
        xil_printf("MIC: could not enable interface 3. Recording video only.\r\n");
        return false;
    }

    /* UAC 1.0 endpoint sampling-frequency control uses three LE bytes. */
    uint8_t rate[] = {(uint8_t)MIC_RATE, (uint8_t)(MIC_RATE >> 8),
                      (uint8_t)(MIC_RATE >> 16)};
    if (control(CAMERA_ADDRESS, 0x22, 0x01, 0x0100,
                MIC_ENDPOINT, rate, sizeof(rate)) != sizeof(rate)) {
        uint8_t actual_rate[sizeof(rate)];
        const int length = control(CAMERA_ADDRESS, 0xA2, 0x81, 0x0100,
                                   MIC_ENDPOINT, actual_rate, sizeof(actual_rate));
        if (length != sizeof(actual_rate) || memcmp(actual_rate, rate, sizeof(rate)) != 0) {
            (void)control(CAMERA_ADDRESS, 0x01, 0x0B, 0,
                          MIC_STREAM_INTERFACE, NULL, 0);
            xil_printf("MIC: could not confirm 48000 Hz. Recording video only.\r\n");
            return false;
        }
    }

    /* Clear the microphone feature unit's master mute, if accepted. */
    uint8_t unmuted = 0;
    const uint16_t unit = (MIC_FEATURE_UNIT << 8) | MIC_CONTROL_INTERFACE;
    (void)control(CAMERA_ADDRESS, 0x21, 0x01, 0x0100, unit, &unmuted, 1);
    xil_printf("MIC: enabled 48000 Hz mono PCM on endpoint 0x85\r\n");
    return true;
}

static void arm_iso_frame(unsigned slot)
{
    for (unsigned uframe = 0; uframe < MICROFRAMES; ++uframe) {
        iso_td[slot].transaction[uframe] = iso_transaction[uframe];
    }
    if (audio_active) {
        /* High speed bInterval=4 means 2^(4-1) microframes, once per ms. */
        mic_td[slot].transaction[0] = ITD_ACTIVE | (MIC_MAX_PACKET << 16) |
                                      (physical(mic_data[slot]) & 0xFFFu);
    }
    memory_barrier();
}

static void prepare_periodic(unsigned max_packet, unsigned transactions)
{
    const unsigned payload = max_packet * transactions;
    for (unsigned uframe = 0; uframe < MICROFRAMES; ++uframe) {
        /* The low 15 bits encode the offset into the buffer pages. */
        iso_transaction[uframe] = ITD_ACTIVE | (payload << 16) | (uframe * SLOT_BYTES);
    }
    for (unsigned slot = 0; slot < FRAME_LIST_COUNT; ++slot) {
        Itd *td = &iso_td[slot];
        const uint32_t base = physical(iso_data[slot]);
        td->next = LINK_END;
        if (audio_active) {
            Itd *mic = &mic_td[slot];
            const uint32_t mic_page = physical(mic_data[slot]) & ~0xFFFu;
            mic->next = LINK_END;
            mic->page[0] = mic_page | CAMERA_ADDRESS | ((MIC_ENDPOINT & 0x0Fu) << 8);
            mic->page[1] = mic_page | MIC_MAX_PACKET | (1u << 11); /* IN */
            mic->page[2] = mic_page | 1u; /* One transaction per interval. */
            td->next = physical(mic);    /* Link the second iTD for this frame. */
        }
        for (unsigned page = 0; page < ISO_FRAME_BYTES / 4096u; ++page) {
            td->page[page] = base + page * 4096u;
        }
        td->page[6] = 0;
        td->page[0] |= CAMERA_ADDRESS | (CAMERA_ENDPOINT << 8);
        td->page[1] |= max_packet | (1u << 11); /* IN */
        td->page[2] |= transactions;         /* EHCI Mult is the actual count. */
        periodic_list[slot] = physical(td);  /* Link type 0 = iTD. */
        arm_iso_frame(slot);
    }
    usb_write(USB_PERIODIC_BASE, physical(periodic_list));
}

static bool sd_write(const void *data, UINT count)
{
    UINT written = 0;
    const FRESULT result = f_write(&clip.file, data, count, &written);
    if (result != FR_OK || written != count) {
        xil_printf("SD: write result %d, wrote %d of %d bytes\r\n",
                   (int)result, (int)written, (int)count);
        return false;
    }
    return true;
}

static uint64_t round_to_cluster(uint64_t bytes)
{
    return ((bytes + cluster_bytes - 1u) / cluster_bytes) * cluster_bytes;
}

static uint32_t riff_chunk_bytes(uint32_t size)
{
    return 8u + size + (size & 1u);
}

static bool clip_has_room(uint32_t video_bytes, uint32_t pending_audio_bytes)
{
    uint64_t final_size = clip.movi_end + 8u; /* idx1 header */
    uint32_t entries = clip.chunk_count;
    if (video_bytes != 0) {
        final_size += riff_chunk_bytes(video_bytes);
        ++entries;
    }
    if (pending_audio_bytes != 0) {
        final_size += riff_chunk_bytes(pending_audio_bytes);
        ++entries;
    }
    return entries <= MAX_CLIP_CHUNKS &&
           round_to_cluster(final_size + 16u * entries) <= clip.budget;
}

static bool write_avi_chunk(const char id[4], uint8_t *chunk, uint32_t payload_bytes)
{
    if (clip.chunk_count >= MAX_CLIP_CHUNKS) {
        xil_printf("REC: AVI chunk index is full\r\n");
        return false;
    }
    memcpy(chunk, id, 4);
    set32(chunk + 4, payload_bytes);
    if (payload_bytes & 1u) {
        chunk[8u + payload_bytes] = 0;
    }
    const uint32_t chunk_size = riff_chunk_bytes(payload_bytes);
    if (!sd_write(chunk, chunk_size)) {
        return false;
    }

    uint8_t *entry = avi_index + 8u + 16u * clip.chunk_count;
    memcpy(entry, id, 4);
    set32(entry + 4, 0x10); /* AVIIF_KEYFRAME, independent JPEG and PCM chunks. */
    set32(entry + 8, clip.movi_end - (clip.header_bytes - 4u));
    set32(entry + 12, payload_bytes);
    clip.movi_end += chunk_size;
    ++clip.chunk_count;
    return true;
}

static bool flush_audio(void)
{
    if (clip.audio_pending == 0) {
        return true;
    }
    if (!write_avi_chunk("01wb", audio_chunk, clip.audio_pending)) {
        clip.audio_pending = 0; /* A partial chunk is rolled back by close_clip. */
        return false;
    }
    clip.audio_samples += clip.audio_pending / MIC_SAMPLE_BYTES;
    clip.audio_pending = 0;
    return true;
}

static RecordResult open_clip(uint32_t first_ms)
{
    DWORD free_clusters;
    FATFS *volume;
    FRESULT result = f_getfree("0:/", &free_clusters, &volume);
    if (result != FR_OK) {
        xil_printf("SD: f_getfree failed (%d)\r\n", (int)result);
        return SD_ERROR;
    }
    cluster_bytes = (uint64_t)volume->csize * 512u; /* SD sectors are 512 bytes. */
    const uint64_t free_bytes = (uint64_t)free_clusters * cluster_bytes;
    const uint64_t reserve = 2u * cluster_bytes + SD_RESERVE_BYTES;
    clip.header_bytes = AVI_VIDEO_HEADER_BYTES + (audio_active ? AVI_AUDIO_STREAM_BYTES : 0u);
    uint64_t minimum_clip = clip.header_bytes + riff_chunk_bytes((uint32_t)jpeg_bytes) + 24u;
    if (audio_active) {
        minimum_clip += riff_chunk_bytes(MIC_MAX_PACKET) + 16u;
    }
    if (free_bytes < reserve + round_to_cluster(minimum_clip)) {
        return CARD_FULL;
    }
    clip.budget = free_bytes - reserve;

    do {
        if (next_clip_number > 9999u) {
            xil_printf("SD: all four-digit clip names exhausted\r\n");
            return SD_ERROR;
        }
        (void)snprintf(clip.path, sizeof(clip.path), "0:/CLIP%04u.AVI", next_clip_number++);
        result = f_open(&clip.file, clip.path, FA_CREATE_NEW | FA_WRITE);
    } while (result == FR_EXIST);
    if (result != FR_OK) {
        xil_printf("SD: f_open failed (%d)\r\n", (int)result);
        return SD_ERROR;
    }

    clip.open = true;
    clip.frame_count = 0;
    clip.chunk_count = 0;
    clip.audio_samples = 0;
    clip.audio_pending = 0;
    clip.max_jpeg = 0;
    clip.first_frame_ms = first_ms;
    clip.last_frame_ms = first_ms;
    clip.movi_end = clip.header_bytes;
    uint8_t placeholder[AVI_MAX_HEADER_BYTES] = {0};
    if (!sd_write(placeholder, clip.header_bytes)) {
        (void)f_close(&clip.file);
        clip.open = false;
        return SD_ERROR;
    }
    return RECORDING;
}

static void make_avi_header(uint8_t *h, uint32_t file_size)
{
    const uint32_t elapsed_ms = clip.last_frame_ms - clip.first_frame_ms;
    uint32_t rate = CAMERA_FPS;
    uint32_t scale = 1;
    if (clip.frame_count > 1u && elapsed_ms != 0u) {
        /* Use the observed cadence so dropped frames do not speed up playback. */
        rate = (clip.frame_count - 1u) * 1000u;
        scale = elapsed_ms;
    }

    memset(h, 0, clip.header_bytes);
    memcpy(h + 0, "RIFF", 4);
    set32(h + 4, file_size - 8u);
    memcpy(h + 8, "AVI LIST", 8);
    set32(h + 16, 192u + (audio_active ? AVI_AUDIO_STREAM_BYTES : 0u));
    memcpy(h + 20, "hdrlavih", 8);
    set32(h + 28, 56);
    set32(h + 32, (uint32_t)((1000000ull * scale + rate / 2u) / rate));
    const uint32_t peak_video_rate = (uint32_t)((uint64_t)clip.max_jpeg * rate / scale);
    set32(h + 36, peak_video_rate + (audio_active ? MIC_BYTES_PER_SECOND : 0u));
    set32(h + 44, audio_active ? 0x110u : 0x10u); /* Indexed, interleaved if audio. */
    set32(h + 48, clip.frame_count);
    set32(h + 56, audio_active ? 2u : 1u);
    set32(h + 60, clip.max_jpeg);
    set32(h + 64, FRAME_WIDTH);
    set32(h + 68, FRAME_HEIGHT);

    memcpy(h + 88, "LIST", 4);
    set32(h + 92, 116);
    memcpy(h + 96, "strlstrh", 8);
    set32(h + 104, 56);
    memcpy(h + 108, "vidsMJPG", 8);
    set32(h + 128, scale);
    set32(h + 132, rate);
    set32(h + 140, clip.frame_count);
    set32(h + 144, clip.max_jpeg);
    set32(h + 148, UINT32_MAX); /* Default codec quality. */
    set16(h + 160, FRAME_WIDTH);
    set16(h + 162, FRAME_HEIGHT);

    memcpy(h + 164, "strf", 4);
    set32(h + 168, 40);
    set32(h + 172, 40); /* BITMAPINFOHEADER size. */
    set32(h + 176, FRAME_WIDTH);
    set32(h + 180, FRAME_HEIGHT);
    set16(h + 184, 1);
    set16(h + 186, 24);
    memcpy(h + 188, "MJPG", 4);
    set32(h + 192, FRAME_WIDTH * FRAME_HEIGHT * 3u);

    if (audio_active) {
        uint8_t *audio = h + 212; /* Audio stream LIST, after the video stream. */
        memcpy(audio + 0, "LIST", 4);
        set32(audio + 4, 92);
        memcpy(audio + 8, "strlstrh", 8);
        set32(audio + 16, 56);
        memcpy(audio + 20, "auds", 4);
        set32(audio + 40, MIC_SAMPLE_BYTES);      /* dwScale = nBlockAlign. */
        set32(audio + 44, MIC_BYTES_PER_SECOND);  /* dwRate. */
        set32(audio + 52, clip.audio_samples);    /* dwLength, in samples. */
        set32(audio + 56, AUDIO_CHUNK_BYTES + MIC_MAX_PACKET);
        set32(audio + 60, UINT32_MAX);             /* dwQuality. */
        set32(audio + 64, MIC_SAMPLE_BYTES);      /* dwSampleSize. */
        memcpy(audio + 76, "strf", 4);
        set32(audio + 80, 16);
        set16(audio + 84, 1);                    /* WAVE_FORMAT_PCM. */
        set16(audio + 86, 1);                    /* Mono. */
        set32(audio + 88, MIC_RATE);
        set32(audio + 92, MIC_BYTES_PER_SECOND);
        set16(audio + 96, MIC_SAMPLE_BYTES);
        set16(audio + 98, 16);
    }

    uint8_t *movi = h + clip.header_bytes - 12u;
    memcpy(movi, "LIST", 4);
    set32(movi + 4, clip.movi_end - (clip.header_bytes - 4u));
    memcpy(movi + 8, "movi", 4);
}

static bool close_clip(void)
{
    if (!clip.open) {
        return true;
    }

    if (clip.frame_count == 0u) {
        const FRESULT result = f_close(&clip.file);
        clip.open = false;
        return result == FR_OK && f_unlink(clip.path) == FR_OK;
    }

    /* If a frame write stopped partway through, discard its trailing bytes. */
    bool ok = f_lseek(&clip.file, clip.movi_end) == FR_OK;
    if (ok && f_size(&clip.file) > clip.movi_end) {
        ok = f_truncate(&clip.file) == FR_OK;
    }
    bool audio_ok = true;
    if (ok && !flush_audio()) {
        audio_ok = false;
        /* Recover the complete chunks if the final audio write was short. */
        ok = f_lseek(&clip.file, clip.movi_end) == FR_OK &&
             f_truncate(&clip.file) == FR_OK;
    }
    const uint32_t index_bytes = 16u * clip.chunk_count;
    memcpy(avi_index, "idx1", 4);
    set32(avi_index + 4, index_bytes);
    if (ok) {
        ok = sd_write(avi_index, 8u + index_bytes);
    }
    if (ok) {
        uint8_t header[AVI_MAX_HEADER_BYTES];
        make_avi_header(header, clip.movi_end + 8u + index_bytes);
        ok = f_lseek(&clip.file, 0) == FR_OK && sd_write(header, clip.header_bytes);
    }
    const FRESULT close_result = f_close(&clip.file);
    clip.open = false;
    if (!ok || close_result != FR_OK) {
        xil_printf("SD: could not finalize %s (close result %d)\r\n",
                   clip.path, (int)close_result);
        return false;
    }
    if (audio_active) {
        xil_printf("SD: saved %s (%d frames, %d audio samples)\r\n",
                   clip.path, (int)clip.frame_count, (int)clip.audio_samples);
    } else {
        xil_printf("SD: saved %s (%d frames)\r\n", clip.path, (int)clip.frame_count);
    }
    return audio_ok;
}

static RecordResult save_jpeg(uint32_t frame_ms)
{
    if (clip.open && (frame_ms - clip.first_frame_ms >= CLIP_SECONDS * 1000u ||
                      clip.frame_count == MAX_CLIP_FRAMES)) {
        if (!close_clip()) {
            return SD_ERROR;
        }
    }
    if (!clip.open) {
        const RecordResult result = open_clip(frame_ms);
        if (result != RECORDING) {
            return result;
        }
    }

    const uint32_t size = (uint32_t)jpeg_bytes;
    if (!clip_has_room(size, clip.audio_pending)) {
        return CARD_FULL;
    }

    if (!write_avi_chunk("00dc", jpeg_chunk, size)) {
        return SD_ERROR;
    }

    clip.last_frame_ms = frame_ms;
    if (size > clip.max_jpeg) {
        clip.max_jpeg = size;
    }
    ++clip.frame_count;
    ++total_frames;
    if (total_frames == 1u) {
        xil_printf("REC: first JPEG saved. Press q to stop and close the clip.\r\n");
    }
    return RECORDING;
}

static RecordResult save_mic_packet(unsigned slot)
{
    const uint32_t token = mic_td[slot].transaction[0];
    uint32_t bytes = (token >> 16) & 0xFFFu;
    const bool valid = !(token & (ITD_ACTIVE | ITD_ERROR_MASK)) &&
                       bytes != 0 && bytes <= MIC_MAX_PACKET &&
                       (bytes % MIC_SAMPLE_BYTES) == 0;
    if (valid && !first_mic_packet) {
        first_mic_packet = true;
        xil_printf("MIC: receiving PCM samples\r\n");
    }
    if (!clip.open) {
        return RECORDING;
    }

    if (!valid) {
        /* A missed USB frame is one millisecond. Fill it with PCM silence. */
        bytes = MIC_NOMINAL_PACKET;
    }
    if (!clip_has_room(0, clip.audio_pending + bytes)) {
        return CARD_FULL;
    }

    uint8_t *destination = audio_chunk + 8u + clip.audio_pending;
    if (valid) {
        memcpy(destination, mic_data[slot], bytes);
    } else {
        memset(destination, 0, bytes);
    }
    clip.audio_pending += bytes;
    if (clip.audio_pending >= AUDIO_CHUNK_BYTES && !flush_audio()) {
        return SD_ERROR;
    }
    return RECORDING;
}

static RecordResult consume_payload(const uint8_t *payload, unsigned length,
                                    uint32_t frame_ms)
{
    if (length < 2 || payload[0] < 2 || payload[0] > length) {
        skip_fid = true;
        return RECORDING;
    }
    const unsigned header_length = payload[0];
    const uint8_t flags = payload[1];
    const int fid = flags & 1u;
    if (fid != current_fid) {
        current_fid = fid;
        jpeg_bytes = 0;
        skip_fid = false;
    }
    const unsigned data_length = length - header_length;
    if ((flags & 0x40u) || data_length > JPEG_MAX - jpeg_bytes) {
        skip_fid = true;
    }
    if (skip_fid) {
        return RECORDING;
    }
    memcpy(jpeg_chunk + 8u + jpeg_bytes, payload + header_length, data_length);
    jpeg_bytes += data_length;
    if (!(flags & 2u)) {
        return RECORDING;
    }
    skip_fid = true;

    const uint8_t *jpeg = jpeg_chunk + 8u;
    while (jpeg_bytes != 0 && jpeg[jpeg_bytes - 1u] == 0) {
        --jpeg_bytes; /* Some camera firmware pads the last UVC packet. */
    }
    if (jpeg_bytes >= 4u && jpeg[0] == 0xFF && jpeg[1] == 0xD8 &&
        jpeg[jpeg_bytes - 2u] == 0xFF && jpeg[jpeg_bytes - 1u] == 0xD9) {
        return save_jpeg(frame_ms);
    }
    return RECORDING;
}

static bool stop_key_received(void)
{
    if (Xil_In32(UART1_BASE + 0x2Cu) & 2u) { /* RX FIFO empty. */
        return false;
    }
    const uint8_t key = (uint8_t)Xil_In32(UART1_BASE + 0x30u);
    return key == 'q' || key == 'Q';
}

static unsigned current_usb_frame(void)
{
    return (usb_read(USB_FRAME_INDEX) >> 3) & (FRAME_LIST_COUNT - 1u);
}

static RecordResult record_video(void)
{
    unsigned first_slot = current_usb_frame();
    unsigned last_slot = first_slot;
    uint32_t produced = 0;
    uint32_t consumed = 0;
    uint32_t recent_poll = milliseconds();
    uint32_t last_video = recent_poll;
    uint32_t previous_video_count = 0;

    usb_write(USB_COMMAND, usb_read(USB_COMMAND) | CMD_PERIODIC);
    if (!wait_bits(USB_STATUS, STS_PERIODIC, STS_PERIODIC, 100)) {
        xil_printf("USB: periodic schedule did not start\r\n");
        return SD_ERROR;
    }
    xil_printf("REC: waiting for video packets\r\n");

    for (;;) {
        const uint32_t now = milliseconds();
        if (stop_key_received()) {
            return STOPPED;
        }
        if (!(usb_read(USB_PORT) & PORT_ENABLED) || (usb_read(USB_STATUS) & STS_HOST_ERROR)) {
            xil_printf("USB: camera disconnected or controller fault\r\n");
            return SD_ERROR;
        }
        if (now - recent_poll >= FRAME_LIST_COUNT - 4u) {
            xil_printf("REC: SD write stalled longer than the USB transfer queue\r\n");
            return SD_ERROR;
        }
        recent_poll = now;
        const unsigned hw_slot = current_usb_frame();
        produced += (hw_slot - last_slot) & (FRAME_LIST_COUNT - 1u);
        last_slot = hw_slot;
        if (produced - consumed >= FRAME_LIST_COUNT - 4u) {
            xil_printf("REC: USB queue overrun while saving to SD\r\n");
            return SD_ERROR;
        }
        if (total_frames != previous_video_count) {
            previous_video_count = total_frames;
            last_video = now;
        } else if (now - last_video >= STREAM_IDLE_TIMEOUT_MS) {
            xil_printf("USB: no complete JPEG for 5 s (payloads %d, transfer errors %d)\r\n",
                       (int)iso_payloads, (int)iso_errors);
            return SD_ERROR;
        }
        /* Let one additional USB frame pass before reading DMA results. */
        if (produced - consumed <= 1u) {
            continue;
        }

        const unsigned slot = (first_slot + consumed) & (FRAME_LIST_COUNT - 1u);
        memory_barrier();
        for (unsigned uframe = 0; uframe < MICROFRAMES; ++uframe) {
            const uint32_t token = iso_td[slot].transaction[uframe];
            const unsigned length = (token >> 16) & 0xFFFu;
            if ((token & (ITD_ACTIVE | ITD_ERROR_MASK)) || length > SLOT_BYTES) {
                ++iso_errors;
                skip_fid = true;
                continue;
            }
            if (length != 0) {
                ++iso_payloads;
                RecordResult result = consume_payload(iso_data[slot] + SLOT_BYTES * uframe,
                                                       length, consumed);
                if (result != RECORDING) {
                    return result;
                }
            }
        }
        if (audio_active) {
            const RecordResult result = save_mic_packet(slot);
            if (result != RECORDING) {
                return result;
            }
        }
        arm_iso_frame(slot);
        ++consumed;
    }
}

int main(void)
{
    xil_printf("\r\nZybo webcam to SD recorder\r\n");
    Xil_Out32(GLOBAL_TIMER_CONTROL, GLOBAL_TIMER_ENABLE);
    FRESULT mount_result = f_mount(&filesystem, "0:/", 1);
    if (mount_result != FR_OK) {
        xil_printf("SD: mount failed (%d). Check FAT32 and xilffs.\r\n", (int)mount_result);
        return 1;
    }
    xil_printf("SD: mounted\r\n");
    /* Populate FatFs's free cluster count before USB starts streaming. */
    DWORD free_clusters;
    FATFS *volume;
    const FRESULT space_result = f_getfree("0:/", &free_clusters, &volume);
    if (space_result != FR_OK) {
        xil_printf("SD: free space check failed (%d)\r\n", (int)space_result);
        (void)f_mount(NULL, "0:/", 0);
        return 1;
    }
    if ((uint64_t)free_clusters * volume->csize * 512u <= SD_RESERVE_BYTES) {
        xil_printf("REC: SD is already full\r\n");
        (void)f_mount(NULL, "0:/", 0);
        return 0;
    }
    Xil_DCacheDisable();
    unsigned max_packet = 0;
    unsigned transactions = 0;
    RecordResult result = SD_ERROR;
    if (host_start() && camera_configure(&max_packet, &transactions)) {
        if (RECORD_AUDIO) {
            audio_active = microphone_configure();
        }
        prepare_periodic(max_packet, transactions);
        result = record_video();
    }
    if (usb_running) {
        usb_write(USB_COMMAND, 0);
        if (!wait_bits(USB_STATUS, STS_HALTED, STS_HALTED, 100)) {
            xil_printf("USB: controller stop timed out\r\n");
            result = SD_ERROR;
        }
    }
    if (!close_clip()) {
        result = SD_ERROR;
    }
    if (audio_active && !first_mic_packet) {
        xil_printf("MIC: no valid microphone packets received\r\n");
    }
    (void)f_mount(NULL, "0:/", 0);
    if (result == CARD_FULL) {
        xil_printf("REC: SD is full. Last clip closed.\r\n");
    } else if (result == STOPPED) {
        xil_printf("REC: stopped. Last clip closed.\r\n");
    } else {
        xil_printf("REC: stopped on error\r\n");
    }
    return (result == CARD_FULL || result == STOPPED) ? 0 : 1;
}
