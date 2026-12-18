/******************************************************************************
*
* Copyright (C) 2009 - 2014 Xilinx, Inc.  All rights reserved.
*
* Permission is hereby granted, free of charge, to any person obtaining a copy
* of this software and associated documentation files (the "Software"), to deal
* in the Software without restriction, including without limitation the rights
* to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
* copies of the Software, and to permit persons to whom the Software is
* furnished to do so, subject to the following conditions:
*
* The above copyright notice and this permission notice shall be included in
* all copies or substantial portions of the Software.
*
* Use of the Software is limited solely to applications:
* (a) running on a Xilinx device, or
* (b) that interact with a Xilinx device through a bus or interconnect.
*
* THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
* IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
* FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL
* XILINX  BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER LIABILITY,
* WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM, OUT OF
* OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
* SOFTWARE.
*
* Except as contained in this notice, the name of the Xilinx shall not be used
* in advertising or otherwise to promote the sale, use or other dealings in
* this Software without prior written authorization from Xilinx.
*
******************************************************************************/

/*
 * helloworld.c: simple test application
 *
 * This application configures UART 16550 to baud rate 9600.
 * PS7 UART (Zynq) is not initialized by this application, since
 * bootrom/bsp configures it to baud rate 115200
 *
 * ------------------------------------------------
 * | UART TYPE   BAUD RATE                        |
 * ------------------------------------------------
 *   uartns550   9600
 *   uartlite    Configurable only in HW design
 *   ps7_uart    115200 (configured by bootrom/bsp)
 */

/* Components used:
 * 		Ultrasonic sensor SR04 - Placed above food tray and measures the distance from the food
 * 								 short distance = food tray is full   long distance = food tray is empty
 * 								 When food tray is empty it will make the servo move
 * 		Servo Motor            - moves a ring inside the food container to dispense food
 *
*/

#include <stdio.h>
#include "platform.h"
#include "xil_printf.h"
#include "xgpio.h"
#include "xparameters.h"

#include "xtime_l.h"
#include "sleep.h"

#include <stdio.h>
#include "platform.h"
#include "xil_printf.h"
#include "xgpio.h"
#include "xparameters.h"
#include "xtime_l.h"
#include "sleep.h"

#define LOW_FOOD_MM   40     // more than this = bowl is low
#define COOLDOWN_SEC  30

static XGpio servo, ultra;

static void servo_us(u32 us) {
    XGpio_DiscreteWrite(&servo, 1, us * 50);
}

// Echo pulse width in us, or 0 if the sensor didn't respond
static u32 echo_us(void) {
    XTime t0, now;

    XGpio_DiscreteWrite(&ultra, 1, 1);
    usleep(10);
    XGpio_DiscreteWrite(&ultra, 1, 0);

    XTime_GetTime(&t0);
    while (!(XGpio_DiscreteRead(&ultra, 2) & 1)) {
        XTime_GetTime(&now);
        if ((now - t0) > COUNTS_PER_SECOND / 30) return 0;
    }
    XTime_GetTime(&t0);
    while (XGpio_DiscreteRead(&ultra, 2) & 1) {
        XTime_GetTime(&now);
        if ((now - t0) > COUNTS_PER_SECOND / 20) return 0;   // 50 ms
    }
    return (u32)(((now - t0) * 1000000ULL) / COUNTS_PER_SECOND);
}

// Median of 5 valid readings in mm, or 0 if fewer than 3 are valid
static u32 distance_mm(void) {
    u32 s[5], n = 0;
    for (int i = 0; i < 5; i++) {
        u32 us = echo_us();
        if (us >= 116 && us <= 23200)        // 2 cm to 400 cm
            s[n++] = (us * 10) / 58;
        usleep(60000);
    }
    if (n < 3) return 0;
    for (u32 i = 1; i < n; i++) {            // sort
        u32 k = s[i];
        int j = (int)i - 1;
        while (j >= 0 && s[j] > k) { s[j + 1] = s[j]; j--; }
        s[j + 1] = k;
    }
    return s[n / 2];
}

int main()
{
    init_platform();

    XGpio_Initialize(&servo, XPAR_AXI_GPIO_0_DEVICE_ID);
    XGpio_Initialize(&ultra, XPAR_AXI_GPIO_1_DEVICE_ID);
    XGpio_SetDataDirection(&servo, 1, 0x0);
    XGpio_SetDataDirection(&ultra, 1, 0x0);   // Trig out
    XGpio_SetDataDirection(&ultra, 2, 0x1);   // Echo in

    servo_us(0);
    xil_printf("Ready\r\n");

    while (1) {
        u32 mm = distance_mm();

        if (mm == 0) {
            xil_printf("No valid reading\r\n");   // never triggers the servo
            continue;
        }
        xil_printf("%lu mm\r\n", mm);

        if (mm > LOW_FOOD_MM) {
            xil_printf("Low food: dispensing\r\n");
            servo_us(1000);  sleep(2);
            servo_us(2000);  sleep(2);
            servo_us(1000);  sleep(2);
            servo_us(0);
            sleep(COOLDOWN_SEC);
        }
    }
}

