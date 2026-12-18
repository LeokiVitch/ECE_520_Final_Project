-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- Copyright 2022-2023 Advanced Micro Devices, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2023.1 (win64) Build 3865809 Sun May  7 15:05:29 MDT 2023
-- Date        : Sat Dec  5 01:37:59 2026
-- Host        : eves running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode synth_stub
--               c:/Users/domev/ECE520/final_project_520/final_project_520.gen/sources_1/bd/dispenser/ip/dispenser_servo_pwm_0_0/dispenser_servo_pwm_0_0_stub.vhdl
-- Design      : dispenser_servo_pwm_0_0
-- Purpose     : Stub declaration of top-level module interface
-- Device      : xc7z010clg400-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity dispenser_servo_pwm_0_0 is
  Port ( 
    clk : in STD_LOGIC;
    rst_n : in STD_LOGIC;
    pulse_ticks : in STD_LOGIC_VECTOR ( 31 downto 0 );
    servo_pwm : out STD_LOGIC
  );

end dispenser_servo_pwm_0_0;

architecture stub of dispenser_servo_pwm_0_0 is
attribute syn_black_box : boolean;
attribute black_box_pad_pin : string;
attribute syn_black_box of stub : architecture is true;
attribute black_box_pad_pin of stub : architecture is "clk,rst_n,pulse_ticks[31:0],servo_pwm";
attribute X_CORE_INFO : string;
attribute X_CORE_INFO of stub : architecture is "servo_pwm,Vivado 2023.1";
begin
end;
