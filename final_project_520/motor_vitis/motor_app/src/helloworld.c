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
// This files was used to check if pins were configured correctly
#include <stdio.h>
#include "platform.h"
#include "xil_printf.h"
#include "xgpio.h"
#include "xparameters.h"]

#include "sleep.h"

#define TICKS_PER_US 50
static XGpio servo;

static void servo_set_us(u32 us)
{
	XGpio_DiscreteWrite(&servo, 1, us * TICKS_PER_US);
}

int main()
{
init_platform();

#ifdef XPAR_AXI_GPIO_0_DEVICE_ID
    int status = XGpio_Initialize(&servo, XPAR_AXI_GPIO_0_DEVICE_ID);
#else
    int status = XGpio_Initialize(&servo, XPAR_XGPIO_0_BASEADDR);
#endif
    if (status != XST_SUCCESS) {
    	xil_printf("GPIO init failed\r\n");
    	return -1;
    }
    XGpio_SetDataDirection(&servo, 1, 0x0);   // channel 1 = outputs

    xil_printf("Servo test start\r\n");

    servo_set_us(1500);  sleep(2);   // center
    servo_set_us(1000);  sleep(2);   // one end
    servo_set_us(2000);  sleep(2);   // other end
    servo_set_us(1500);  sleep(2);   // back to center
    servo_set_us(0);                 // stop pulses

    xil_printf("Done\r\n");

    cleanup_platform();
    return 0;
}
