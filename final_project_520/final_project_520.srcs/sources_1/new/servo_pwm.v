`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/05/2026 12:03:11 AM
// Design Name: 
// Module Name: servo_pwm
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module servo_pwm(
    input wire clk, // 50 MHz clock
    input wire rst_n, // active-low reset
    input wire[31:0] pulse_ticks, //pulse width in clock cycles
    output reg servo_pwm 
    );
    
    localparam integer PERIOD_TICKS = 1_000_000; // 20 ms at 50MHz
    
    reg[31:0] counter;
    
    always @(posedge clk) begin 
        if (!rst_n) begin 
            counter <= 32'd0;
            servo_pwm <= 1'b0;
        end
        else begin
            if (counter >= PERIOD_TICKS - 1)
                counter <= 32'd0;
            else 
                counter <= counter + 1'b1;
            if(counter < pulse_ticks)
                servo_pwm <= 1'b1;
            else 
                servo_pwm <= 1'b0;
            end
          end
endmodule
