// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2023 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2023.1 (win64) Build 3865809 Sun May  7 15:05:29 MDT 2023
// Date        : Sat Dec  5 01:37:59 2026
// Host        : eves running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim -rename_top decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix -prefix
//               decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ dispenser_servo_pwm_0_0_sim_netlist.v
// Design      : dispenser_servo_pwm_0_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7z010clg400-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "dispenser_servo_pwm_0_0,servo_pwm,{}" *) (* DowngradeIPIdentifiedWarnings = "yes" *) (* IP_DEFINITION_SOURCE = "module_ref" *) 
(* X_CORE_INFO = "servo_pwm,Vivado 2023.1" *) 
(* NotValidForBitStream *)
module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix
   (clk,
    rst_n,
    pulse_ticks,
    servo_pwm);
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 clk CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME clk, FREQ_HZ 50000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN dispenser_processing_system7_0_0_FCLK_CLK0, INSERT_VIP 0" *) input clk;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 rst_n RST" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME rst_n, POLARITY ACTIVE_LOW, INSERT_VIP 0" *) input rst_n;
  input [31:0]pulse_ticks;
  output servo_pwm;

  wire clk;
  wire [31:0]pulse_ticks;
  wire rst_n;
  wire servo_pwm;

  decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_servo_pwm inst
       (.clk(clk),
        .pulse_ticks(pulse_ticks),
        .rst_n(rst_n),
        .servo_pwm(servo_pwm));
endmodule

module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_servo_pwm
   (servo_pwm,
    clk,
    pulse_ticks,
    rst_n);
  output servo_pwm;
  input clk;
  input [31:0]pulse_ticks;
  input rst_n;

  wire clk;
  wire \counter[0]_i_1_n_0 ;
  wire \counter[0]_i_3_n_0 ;
  wire \counter[0]_i_4_n_0 ;
  wire \counter[0]_i_5_n_0 ;
  wire \counter[0]_i_6_n_0 ;
  wire \counter[0]_i_7_n_0 ;
  wire [19:0]counter_reg;
  wire \counter_reg[0]_i_2_n_0 ;
  wire \counter_reg[0]_i_2_n_1 ;
  wire \counter_reg[0]_i_2_n_2 ;
  wire \counter_reg[0]_i_2_n_3 ;
  wire \counter_reg[0]_i_2_n_4 ;
  wire \counter_reg[0]_i_2_n_5 ;
  wire \counter_reg[0]_i_2_n_6 ;
  wire \counter_reg[0]_i_2_n_7 ;
  wire \counter_reg[12]_i_1_n_0 ;
  wire \counter_reg[12]_i_1_n_1 ;
  wire \counter_reg[12]_i_1_n_2 ;
  wire \counter_reg[12]_i_1_n_3 ;
  wire \counter_reg[12]_i_1_n_4 ;
  wire \counter_reg[12]_i_1_n_5 ;
  wire \counter_reg[12]_i_1_n_6 ;
  wire \counter_reg[12]_i_1_n_7 ;
  wire \counter_reg[16]_i_1_n_1 ;
  wire \counter_reg[16]_i_1_n_2 ;
  wire \counter_reg[16]_i_1_n_3 ;
  wire \counter_reg[16]_i_1_n_4 ;
  wire \counter_reg[16]_i_1_n_5 ;
  wire \counter_reg[16]_i_1_n_6 ;
  wire \counter_reg[16]_i_1_n_7 ;
  wire \counter_reg[4]_i_1_n_0 ;
  wire \counter_reg[4]_i_1_n_1 ;
  wire \counter_reg[4]_i_1_n_2 ;
  wire \counter_reg[4]_i_1_n_3 ;
  wire \counter_reg[4]_i_1_n_4 ;
  wire \counter_reg[4]_i_1_n_5 ;
  wire \counter_reg[4]_i_1_n_6 ;
  wire \counter_reg[4]_i_1_n_7 ;
  wire \counter_reg[8]_i_1_n_0 ;
  wire \counter_reg[8]_i_1_n_1 ;
  wire \counter_reg[8]_i_1_n_2 ;
  wire \counter_reg[8]_i_1_n_3 ;
  wire \counter_reg[8]_i_1_n_4 ;
  wire \counter_reg[8]_i_1_n_5 ;
  wire \counter_reg[8]_i_1_n_6 ;
  wire \counter_reg[8]_i_1_n_7 ;
  wire p_1_in;
  wire [31:0]pulse_ticks;
  wire rst_n;
  wire servo_pwm;
  wire servo_pwm0_carry__0_i_1_n_0;
  wire servo_pwm0_carry__0_i_2_n_0;
  wire servo_pwm0_carry__0_i_3_n_0;
  wire servo_pwm0_carry__0_i_4_n_0;
  wire servo_pwm0_carry__0_i_5_n_0;
  wire servo_pwm0_carry__0_i_6_n_0;
  wire servo_pwm0_carry__0_i_7_n_0;
  wire servo_pwm0_carry__0_i_8_n_0;
  wire servo_pwm0_carry__0_n_0;
  wire servo_pwm0_carry__0_n_1;
  wire servo_pwm0_carry__0_n_2;
  wire servo_pwm0_carry__0_n_3;
  wire servo_pwm0_carry__1_i_1_n_0;
  wire servo_pwm0_carry__1_i_2_n_0;
  wire servo_pwm0_carry__1_i_3_n_0;
  wire servo_pwm0_carry__1_i_4_n_0;
  wire servo_pwm0_carry__1_i_5_n_0;
  wire servo_pwm0_carry__1_i_6_n_0;
  wire servo_pwm0_carry__1_i_7_n_0;
  wire servo_pwm0_carry__1_i_8_n_0;
  wire servo_pwm0_carry__1_n_0;
  wire servo_pwm0_carry__1_n_1;
  wire servo_pwm0_carry__1_n_2;
  wire servo_pwm0_carry__1_n_3;
  wire servo_pwm0_carry__2_i_1_n_0;
  wire servo_pwm0_carry__2_i_2_n_0;
  wire servo_pwm0_carry__2_i_3_n_0;
  wire servo_pwm0_carry__2_i_4_n_0;
  wire servo_pwm0_carry__2_i_5_n_0;
  wire servo_pwm0_carry__2_i_6_n_0;
  wire servo_pwm0_carry__2_i_7_n_0;
  wire servo_pwm0_carry__2_i_8_n_0;
  wire servo_pwm0_carry__2_n_1;
  wire servo_pwm0_carry__2_n_2;
  wire servo_pwm0_carry__2_n_3;
  wire servo_pwm0_carry_i_1_n_0;
  wire servo_pwm0_carry_i_2_n_0;
  wire servo_pwm0_carry_i_3_n_0;
  wire servo_pwm0_carry_i_4_n_0;
  wire servo_pwm0_carry_i_5_n_0;
  wire servo_pwm0_carry_i_6_n_0;
  wire servo_pwm0_carry_i_7_n_0;
  wire servo_pwm0_carry_i_8_n_0;
  wire servo_pwm0_carry_n_0;
  wire servo_pwm0_carry_n_1;
  wire servo_pwm0_carry_n_2;
  wire servo_pwm0_carry_n_3;
  wire servo_pwm_i_1_n_0;
  wire [3:3]\NLW_counter_reg[16]_i_1_CO_UNCONNECTED ;
  wire [3:0]NLW_servo_pwm0_carry_O_UNCONNECTED;
  wire [3:0]NLW_servo_pwm0_carry__0_O_UNCONNECTED;
  wire [3:0]NLW_servo_pwm0_carry__1_O_UNCONNECTED;
  wire [3:0]NLW_servo_pwm0_carry__2_O_UNCONNECTED;

  LUT6 #(
    .INIT(64'hFFA80000FFFFFFFF)) 
    \counter[0]_i_1 
       (.I0(counter_reg[14]),
        .I1(\counter[0]_i_3_n_0 ),
        .I2(\counter[0]_i_4_n_0 ),
        .I3(counter_reg[15]),
        .I4(\counter[0]_i_5_n_0 ),
        .I5(rst_n),
        .O(\counter[0]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFCFFFCFFFCFEFC)) 
    \counter[0]_i_3 
       (.I0(counter_reg[8]),
        .I1(counter_reg[11]),
        .I2(counter_reg[12]),
        .I3(counter_reg[9]),
        .I4(counter_reg[7]),
        .I5(counter_reg[6]),
        .O(\counter[0]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hFEEEEEEEEEEEEEEE)) 
    \counter[0]_i_4 
       (.I0(counter_reg[13]),
        .I1(counter_reg[10]),
        .I2(counter_reg[1]),
        .I3(counter_reg[0]),
        .I4(counter_reg[9]),
        .I5(\counter[0]_i_7_n_0 ),
        .O(\counter[0]_i_4_n_0 ));
  LUT4 #(
    .INIT(16'h8000)) 
    \counter[0]_i_5 
       (.I0(counter_reg[17]),
        .I1(counter_reg[16]),
        .I2(counter_reg[19]),
        .I3(counter_reg[18]),
        .O(\counter[0]_i_5_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \counter[0]_i_6 
       (.I0(counter_reg[0]),
        .O(\counter[0]_i_6_n_0 ));
  LUT4 #(
    .INIT(16'h8000)) 
    \counter[0]_i_7 
       (.I0(counter_reg[5]),
        .I1(counter_reg[4]),
        .I2(counter_reg[3]),
        .I3(counter_reg[2]),
        .O(\counter[0]_i_7_n_0 ));
  FDRE \counter_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .D(\counter_reg[0]_i_2_n_7 ),
        .Q(counter_reg[0]),
        .R(\counter[0]_i_1_n_0 ));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \counter_reg[0]_i_2 
       (.CI(1'b0),
        .CO({\counter_reg[0]_i_2_n_0 ,\counter_reg[0]_i_2_n_1 ,\counter_reg[0]_i_2_n_2 ,\counter_reg[0]_i_2_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b1}),
        .O({\counter_reg[0]_i_2_n_4 ,\counter_reg[0]_i_2_n_5 ,\counter_reg[0]_i_2_n_6 ,\counter_reg[0]_i_2_n_7 }),
        .S({counter_reg[3:1],\counter[0]_i_6_n_0 }));
  FDRE \counter_reg[10] 
       (.C(clk),
        .CE(1'b1),
        .D(\counter_reg[8]_i_1_n_5 ),
        .Q(counter_reg[10]),
        .R(\counter[0]_i_1_n_0 ));
  FDRE \counter_reg[11] 
       (.C(clk),
        .CE(1'b1),
        .D(\counter_reg[8]_i_1_n_4 ),
        .Q(counter_reg[11]),
        .R(\counter[0]_i_1_n_0 ));
  FDRE \counter_reg[12] 
       (.C(clk),
        .CE(1'b1),
        .D(\counter_reg[12]_i_1_n_7 ),
        .Q(counter_reg[12]),
        .R(\counter[0]_i_1_n_0 ));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \counter_reg[12]_i_1 
       (.CI(\counter_reg[8]_i_1_n_0 ),
        .CO({\counter_reg[12]_i_1_n_0 ,\counter_reg[12]_i_1_n_1 ,\counter_reg[12]_i_1_n_2 ,\counter_reg[12]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\counter_reg[12]_i_1_n_4 ,\counter_reg[12]_i_1_n_5 ,\counter_reg[12]_i_1_n_6 ,\counter_reg[12]_i_1_n_7 }),
        .S(counter_reg[15:12]));
  FDRE \counter_reg[13] 
       (.C(clk),
        .CE(1'b1),
        .D(\counter_reg[12]_i_1_n_6 ),
        .Q(counter_reg[13]),
        .R(\counter[0]_i_1_n_0 ));
  FDRE \counter_reg[14] 
       (.C(clk),
        .CE(1'b1),
        .D(\counter_reg[12]_i_1_n_5 ),
        .Q(counter_reg[14]),
        .R(\counter[0]_i_1_n_0 ));
  FDRE \counter_reg[15] 
       (.C(clk),
        .CE(1'b1),
        .D(\counter_reg[12]_i_1_n_4 ),
        .Q(counter_reg[15]),
        .R(\counter[0]_i_1_n_0 ));
  FDRE \counter_reg[16] 
       (.C(clk),
        .CE(1'b1),
        .D(\counter_reg[16]_i_1_n_7 ),
        .Q(counter_reg[16]),
        .R(\counter[0]_i_1_n_0 ));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \counter_reg[16]_i_1 
       (.CI(\counter_reg[12]_i_1_n_0 ),
        .CO({\NLW_counter_reg[16]_i_1_CO_UNCONNECTED [3],\counter_reg[16]_i_1_n_1 ,\counter_reg[16]_i_1_n_2 ,\counter_reg[16]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\counter_reg[16]_i_1_n_4 ,\counter_reg[16]_i_1_n_5 ,\counter_reg[16]_i_1_n_6 ,\counter_reg[16]_i_1_n_7 }),
        .S(counter_reg[19:16]));
  FDRE \counter_reg[17] 
       (.C(clk),
        .CE(1'b1),
        .D(\counter_reg[16]_i_1_n_6 ),
        .Q(counter_reg[17]),
        .R(\counter[0]_i_1_n_0 ));
  FDRE \counter_reg[18] 
       (.C(clk),
        .CE(1'b1),
        .D(\counter_reg[16]_i_1_n_5 ),
        .Q(counter_reg[18]),
        .R(\counter[0]_i_1_n_0 ));
  FDRE \counter_reg[19] 
       (.C(clk),
        .CE(1'b1),
        .D(\counter_reg[16]_i_1_n_4 ),
        .Q(counter_reg[19]),
        .R(\counter[0]_i_1_n_0 ));
  FDRE \counter_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .D(\counter_reg[0]_i_2_n_6 ),
        .Q(counter_reg[1]),
        .R(\counter[0]_i_1_n_0 ));
  FDRE \counter_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .D(\counter_reg[0]_i_2_n_5 ),
        .Q(counter_reg[2]),
        .R(\counter[0]_i_1_n_0 ));
  FDRE \counter_reg[3] 
       (.C(clk),
        .CE(1'b1),
        .D(\counter_reg[0]_i_2_n_4 ),
        .Q(counter_reg[3]),
        .R(\counter[0]_i_1_n_0 ));
  FDRE \counter_reg[4] 
       (.C(clk),
        .CE(1'b1),
        .D(\counter_reg[4]_i_1_n_7 ),
        .Q(counter_reg[4]),
        .R(\counter[0]_i_1_n_0 ));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \counter_reg[4]_i_1 
       (.CI(\counter_reg[0]_i_2_n_0 ),
        .CO({\counter_reg[4]_i_1_n_0 ,\counter_reg[4]_i_1_n_1 ,\counter_reg[4]_i_1_n_2 ,\counter_reg[4]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\counter_reg[4]_i_1_n_4 ,\counter_reg[4]_i_1_n_5 ,\counter_reg[4]_i_1_n_6 ,\counter_reg[4]_i_1_n_7 }),
        .S(counter_reg[7:4]));
  FDRE \counter_reg[5] 
       (.C(clk),
        .CE(1'b1),
        .D(\counter_reg[4]_i_1_n_6 ),
        .Q(counter_reg[5]),
        .R(\counter[0]_i_1_n_0 ));
  FDRE \counter_reg[6] 
       (.C(clk),
        .CE(1'b1),
        .D(\counter_reg[4]_i_1_n_5 ),
        .Q(counter_reg[6]),
        .R(\counter[0]_i_1_n_0 ));
  FDRE \counter_reg[7] 
       (.C(clk),
        .CE(1'b1),
        .D(\counter_reg[4]_i_1_n_4 ),
        .Q(counter_reg[7]),
        .R(\counter[0]_i_1_n_0 ));
  FDRE \counter_reg[8] 
       (.C(clk),
        .CE(1'b1),
        .D(\counter_reg[8]_i_1_n_7 ),
        .Q(counter_reg[8]),
        .R(\counter[0]_i_1_n_0 ));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \counter_reg[8]_i_1 
       (.CI(\counter_reg[4]_i_1_n_0 ),
        .CO({\counter_reg[8]_i_1_n_0 ,\counter_reg[8]_i_1_n_1 ,\counter_reg[8]_i_1_n_2 ,\counter_reg[8]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\counter_reg[8]_i_1_n_4 ,\counter_reg[8]_i_1_n_5 ,\counter_reg[8]_i_1_n_6 ,\counter_reg[8]_i_1_n_7 }),
        .S(counter_reg[11:8]));
  FDRE \counter_reg[9] 
       (.C(clk),
        .CE(1'b1),
        .D(\counter_reg[8]_i_1_n_6 ),
        .Q(counter_reg[9]),
        .R(\counter[0]_i_1_n_0 ));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 servo_pwm0_carry
       (.CI(1'b0),
        .CO({servo_pwm0_carry_n_0,servo_pwm0_carry_n_1,servo_pwm0_carry_n_2,servo_pwm0_carry_n_3}),
        .CYINIT(1'b0),
        .DI({servo_pwm0_carry_i_1_n_0,servo_pwm0_carry_i_2_n_0,servo_pwm0_carry_i_3_n_0,servo_pwm0_carry_i_4_n_0}),
        .O(NLW_servo_pwm0_carry_O_UNCONNECTED[3:0]),
        .S({servo_pwm0_carry_i_5_n_0,servo_pwm0_carry_i_6_n_0,servo_pwm0_carry_i_7_n_0,servo_pwm0_carry_i_8_n_0}));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 servo_pwm0_carry__0
       (.CI(servo_pwm0_carry_n_0),
        .CO({servo_pwm0_carry__0_n_0,servo_pwm0_carry__0_n_1,servo_pwm0_carry__0_n_2,servo_pwm0_carry__0_n_3}),
        .CYINIT(1'b0),
        .DI({servo_pwm0_carry__0_i_1_n_0,servo_pwm0_carry__0_i_2_n_0,servo_pwm0_carry__0_i_3_n_0,servo_pwm0_carry__0_i_4_n_0}),
        .O(NLW_servo_pwm0_carry__0_O_UNCONNECTED[3:0]),
        .S({servo_pwm0_carry__0_i_5_n_0,servo_pwm0_carry__0_i_6_n_0,servo_pwm0_carry__0_i_7_n_0,servo_pwm0_carry__0_i_8_n_0}));
  LUT4 #(
    .INIT(16'h2F02)) 
    servo_pwm0_carry__0_i_1
       (.I0(pulse_ticks[14]),
        .I1(counter_reg[14]),
        .I2(counter_reg[15]),
        .I3(pulse_ticks[15]),
        .O(servo_pwm0_carry__0_i_1_n_0));
  LUT4 #(
    .INIT(16'h2F02)) 
    servo_pwm0_carry__0_i_2
       (.I0(pulse_ticks[12]),
        .I1(counter_reg[12]),
        .I2(counter_reg[13]),
        .I3(pulse_ticks[13]),
        .O(servo_pwm0_carry__0_i_2_n_0));
  LUT4 #(
    .INIT(16'h2F02)) 
    servo_pwm0_carry__0_i_3
       (.I0(pulse_ticks[10]),
        .I1(counter_reg[10]),
        .I2(counter_reg[11]),
        .I3(pulse_ticks[11]),
        .O(servo_pwm0_carry__0_i_3_n_0));
  LUT4 #(
    .INIT(16'h2F02)) 
    servo_pwm0_carry__0_i_4
       (.I0(pulse_ticks[8]),
        .I1(counter_reg[8]),
        .I2(counter_reg[9]),
        .I3(pulse_ticks[9]),
        .O(servo_pwm0_carry__0_i_4_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    servo_pwm0_carry__0_i_5
       (.I0(counter_reg[15]),
        .I1(pulse_ticks[15]),
        .I2(counter_reg[14]),
        .I3(pulse_ticks[14]),
        .O(servo_pwm0_carry__0_i_5_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    servo_pwm0_carry__0_i_6
       (.I0(counter_reg[13]),
        .I1(pulse_ticks[13]),
        .I2(counter_reg[12]),
        .I3(pulse_ticks[12]),
        .O(servo_pwm0_carry__0_i_6_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    servo_pwm0_carry__0_i_7
       (.I0(counter_reg[11]),
        .I1(pulse_ticks[11]),
        .I2(counter_reg[10]),
        .I3(pulse_ticks[10]),
        .O(servo_pwm0_carry__0_i_7_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    servo_pwm0_carry__0_i_8
       (.I0(counter_reg[9]),
        .I1(pulse_ticks[9]),
        .I2(counter_reg[8]),
        .I3(pulse_ticks[8]),
        .O(servo_pwm0_carry__0_i_8_n_0));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 servo_pwm0_carry__1
       (.CI(servo_pwm0_carry__0_n_0),
        .CO({servo_pwm0_carry__1_n_0,servo_pwm0_carry__1_n_1,servo_pwm0_carry__1_n_2,servo_pwm0_carry__1_n_3}),
        .CYINIT(1'b0),
        .DI({servo_pwm0_carry__1_i_1_n_0,servo_pwm0_carry__1_i_2_n_0,servo_pwm0_carry__1_i_3_n_0,servo_pwm0_carry__1_i_4_n_0}),
        .O(NLW_servo_pwm0_carry__1_O_UNCONNECTED[3:0]),
        .S({servo_pwm0_carry__1_i_5_n_0,servo_pwm0_carry__1_i_6_n_0,servo_pwm0_carry__1_i_7_n_0,servo_pwm0_carry__1_i_8_n_0}));
  LUT2 #(
    .INIT(4'hE)) 
    servo_pwm0_carry__1_i_1
       (.I0(pulse_ticks[22]),
        .I1(pulse_ticks[23]),
        .O(servo_pwm0_carry__1_i_1_n_0));
  LUT2 #(
    .INIT(4'hE)) 
    servo_pwm0_carry__1_i_2
       (.I0(pulse_ticks[20]),
        .I1(pulse_ticks[21]),
        .O(servo_pwm0_carry__1_i_2_n_0));
  LUT4 #(
    .INIT(16'h2F02)) 
    servo_pwm0_carry__1_i_3
       (.I0(pulse_ticks[18]),
        .I1(counter_reg[18]),
        .I2(counter_reg[19]),
        .I3(pulse_ticks[19]),
        .O(servo_pwm0_carry__1_i_3_n_0));
  LUT4 #(
    .INIT(16'h2F02)) 
    servo_pwm0_carry__1_i_4
       (.I0(pulse_ticks[16]),
        .I1(counter_reg[16]),
        .I2(counter_reg[17]),
        .I3(pulse_ticks[17]),
        .O(servo_pwm0_carry__1_i_4_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    servo_pwm0_carry__1_i_5
       (.I0(pulse_ticks[23]),
        .I1(pulse_ticks[22]),
        .O(servo_pwm0_carry__1_i_5_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    servo_pwm0_carry__1_i_6
       (.I0(pulse_ticks[21]),
        .I1(pulse_ticks[20]),
        .O(servo_pwm0_carry__1_i_6_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    servo_pwm0_carry__1_i_7
       (.I0(counter_reg[19]),
        .I1(pulse_ticks[19]),
        .I2(counter_reg[18]),
        .I3(pulse_ticks[18]),
        .O(servo_pwm0_carry__1_i_7_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    servo_pwm0_carry__1_i_8
       (.I0(counter_reg[17]),
        .I1(pulse_ticks[17]),
        .I2(counter_reg[16]),
        .I3(pulse_ticks[16]),
        .O(servo_pwm0_carry__1_i_8_n_0));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 servo_pwm0_carry__2
       (.CI(servo_pwm0_carry__1_n_0),
        .CO({p_1_in,servo_pwm0_carry__2_n_1,servo_pwm0_carry__2_n_2,servo_pwm0_carry__2_n_3}),
        .CYINIT(1'b0),
        .DI({servo_pwm0_carry__2_i_1_n_0,servo_pwm0_carry__2_i_2_n_0,servo_pwm0_carry__2_i_3_n_0,servo_pwm0_carry__2_i_4_n_0}),
        .O(NLW_servo_pwm0_carry__2_O_UNCONNECTED[3:0]),
        .S({servo_pwm0_carry__2_i_5_n_0,servo_pwm0_carry__2_i_6_n_0,servo_pwm0_carry__2_i_7_n_0,servo_pwm0_carry__2_i_8_n_0}));
  LUT2 #(
    .INIT(4'hE)) 
    servo_pwm0_carry__2_i_1
       (.I0(pulse_ticks[30]),
        .I1(pulse_ticks[31]),
        .O(servo_pwm0_carry__2_i_1_n_0));
  LUT2 #(
    .INIT(4'hE)) 
    servo_pwm0_carry__2_i_2
       (.I0(pulse_ticks[28]),
        .I1(pulse_ticks[29]),
        .O(servo_pwm0_carry__2_i_2_n_0));
  LUT2 #(
    .INIT(4'hE)) 
    servo_pwm0_carry__2_i_3
       (.I0(pulse_ticks[26]),
        .I1(pulse_ticks[27]),
        .O(servo_pwm0_carry__2_i_3_n_0));
  LUT2 #(
    .INIT(4'hE)) 
    servo_pwm0_carry__2_i_4
       (.I0(pulse_ticks[24]),
        .I1(pulse_ticks[25]),
        .O(servo_pwm0_carry__2_i_4_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    servo_pwm0_carry__2_i_5
       (.I0(pulse_ticks[31]),
        .I1(pulse_ticks[30]),
        .O(servo_pwm0_carry__2_i_5_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    servo_pwm0_carry__2_i_6
       (.I0(pulse_ticks[29]),
        .I1(pulse_ticks[28]),
        .O(servo_pwm0_carry__2_i_6_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    servo_pwm0_carry__2_i_7
       (.I0(pulse_ticks[27]),
        .I1(pulse_ticks[26]),
        .O(servo_pwm0_carry__2_i_7_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    servo_pwm0_carry__2_i_8
       (.I0(pulse_ticks[25]),
        .I1(pulse_ticks[24]),
        .O(servo_pwm0_carry__2_i_8_n_0));
  LUT4 #(
    .INIT(16'h2F02)) 
    servo_pwm0_carry_i_1
       (.I0(pulse_ticks[6]),
        .I1(counter_reg[6]),
        .I2(counter_reg[7]),
        .I3(pulse_ticks[7]),
        .O(servo_pwm0_carry_i_1_n_0));
  LUT4 #(
    .INIT(16'h2F02)) 
    servo_pwm0_carry_i_2
       (.I0(pulse_ticks[4]),
        .I1(counter_reg[4]),
        .I2(counter_reg[5]),
        .I3(pulse_ticks[5]),
        .O(servo_pwm0_carry_i_2_n_0));
  LUT4 #(
    .INIT(16'h2F02)) 
    servo_pwm0_carry_i_3
       (.I0(pulse_ticks[2]),
        .I1(counter_reg[2]),
        .I2(counter_reg[3]),
        .I3(pulse_ticks[3]),
        .O(servo_pwm0_carry_i_3_n_0));
  LUT4 #(
    .INIT(16'h2F02)) 
    servo_pwm0_carry_i_4
       (.I0(pulse_ticks[0]),
        .I1(counter_reg[0]),
        .I2(counter_reg[1]),
        .I3(pulse_ticks[1]),
        .O(servo_pwm0_carry_i_4_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    servo_pwm0_carry_i_5
       (.I0(counter_reg[7]),
        .I1(pulse_ticks[7]),
        .I2(counter_reg[6]),
        .I3(pulse_ticks[6]),
        .O(servo_pwm0_carry_i_5_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    servo_pwm0_carry_i_6
       (.I0(counter_reg[5]),
        .I1(pulse_ticks[5]),
        .I2(counter_reg[4]),
        .I3(pulse_ticks[4]),
        .O(servo_pwm0_carry_i_6_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    servo_pwm0_carry_i_7
       (.I0(counter_reg[3]),
        .I1(pulse_ticks[3]),
        .I2(counter_reg[2]),
        .I3(pulse_ticks[2]),
        .O(servo_pwm0_carry_i_7_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    servo_pwm0_carry_i_8
       (.I0(counter_reg[1]),
        .I1(pulse_ticks[1]),
        .I2(counter_reg[0]),
        .I3(pulse_ticks[0]),
        .O(servo_pwm0_carry_i_8_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    servo_pwm_i_1
       (.I0(p_1_in),
        .I1(rst_n),
        .O(servo_pwm_i_1_n_0));
  FDRE servo_pwm_reg
       (.C(clk),
        .CE(1'b1),
        .D(servo_pwm_i_1_n_0),
        .Q(servo_pwm),
        .R(1'b0));
endmodule
`ifndef GLBL
`define GLBL
`timescale  1 ps / 1 ps

module glbl ();

    parameter ROC_WIDTH = 100000;
    parameter TOC_WIDTH = 0;
    parameter GRES_WIDTH = 10000;
    parameter GRES_START = 10000;

//--------   STARTUP Globals --------------
    wire GSR;
    wire GTS;
    wire GWE;
    wire PRLD;
    wire GRESTORE;
    tri1 p_up_tmp;
    tri (weak1, strong0) PLL_LOCKG = p_up_tmp;

    wire PROGB_GLBL;
    wire CCLKO_GLBL;
    wire FCSBO_GLBL;
    wire [3:0] DO_GLBL;
    wire [3:0] DI_GLBL;
   
    reg GSR_int;
    reg GTS_int;
    reg PRLD_int;
    reg GRESTORE_int;

//--------   JTAG Globals --------------
    wire JTAG_TDO_GLBL;
    wire JTAG_TCK_GLBL;
    wire JTAG_TDI_GLBL;
    wire JTAG_TMS_GLBL;
    wire JTAG_TRST_GLBL;

    reg JTAG_CAPTURE_GLBL;
    reg JTAG_RESET_GLBL;
    reg JTAG_SHIFT_GLBL;
    reg JTAG_UPDATE_GLBL;
    reg JTAG_RUNTEST_GLBL;

    reg JTAG_SEL1_GLBL = 0;
    reg JTAG_SEL2_GLBL = 0 ;
    reg JTAG_SEL3_GLBL = 0;
    reg JTAG_SEL4_GLBL = 0;

    reg JTAG_USER_TDO1_GLBL = 1'bz;
    reg JTAG_USER_TDO2_GLBL = 1'bz;
    reg JTAG_USER_TDO3_GLBL = 1'bz;
    reg JTAG_USER_TDO4_GLBL = 1'bz;

    assign (strong1, weak0) GSR = GSR_int;
    assign (strong1, weak0) GTS = GTS_int;
    assign (weak1, weak0) PRLD = PRLD_int;
    assign (strong1, weak0) GRESTORE = GRESTORE_int;

    initial begin
	GSR_int = 1'b1;
	PRLD_int = 1'b1;
	#(ROC_WIDTH)
	GSR_int = 1'b0;
	PRLD_int = 1'b0;
    end

    initial begin
	GTS_int = 1'b1;
	#(TOC_WIDTH)
	GTS_int = 1'b0;
    end

    initial begin 
	GRESTORE_int = 1'b0;
	#(GRES_START);
	GRESTORE_int = 1'b1;
	#(GRES_WIDTH);
	GRESTORE_int = 1'b0;
    end

endmodule
`endif
