-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- Copyright 2022-2023 Advanced Micro Devices, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2023.1 (win64) Build 3865809 Sun May  7 15:05:29 MDT 2023
-- Date        : Sat Dec  5 01:37:59 2026
-- Host        : eves running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode funcsim -rename_top decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix -prefix
--               decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ dispenser_servo_pwm_0_0_sim_netlist.vhdl
-- Design      : dispenser_servo_pwm_0_0
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xc7z010clg400-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_servo_pwm is
  port (
    servo_pwm : out STD_LOGIC;
    clk : in STD_LOGIC;
    pulse_ticks : in STD_LOGIC_VECTOR ( 31 downto 0 );
    rst_n : in STD_LOGIC
  );
end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_servo_pwm;

architecture STRUCTURE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_servo_pwm is
  signal \counter[0]_i_1_n_0\ : STD_LOGIC;
  signal \counter[0]_i_3_n_0\ : STD_LOGIC;
  signal \counter[0]_i_4_n_0\ : STD_LOGIC;
  signal \counter[0]_i_5_n_0\ : STD_LOGIC;
  signal \counter[0]_i_6_n_0\ : STD_LOGIC;
  signal \counter[0]_i_7_n_0\ : STD_LOGIC;
  signal counter_reg : STD_LOGIC_VECTOR ( 19 downto 0 );
  signal \counter_reg[0]_i_2_n_0\ : STD_LOGIC;
  signal \counter_reg[0]_i_2_n_1\ : STD_LOGIC;
  signal \counter_reg[0]_i_2_n_2\ : STD_LOGIC;
  signal \counter_reg[0]_i_2_n_3\ : STD_LOGIC;
  signal \counter_reg[0]_i_2_n_4\ : STD_LOGIC;
  signal \counter_reg[0]_i_2_n_5\ : STD_LOGIC;
  signal \counter_reg[0]_i_2_n_6\ : STD_LOGIC;
  signal \counter_reg[0]_i_2_n_7\ : STD_LOGIC;
  signal \counter_reg[12]_i_1_n_0\ : STD_LOGIC;
  signal \counter_reg[12]_i_1_n_1\ : STD_LOGIC;
  signal \counter_reg[12]_i_1_n_2\ : STD_LOGIC;
  signal \counter_reg[12]_i_1_n_3\ : STD_LOGIC;
  signal \counter_reg[12]_i_1_n_4\ : STD_LOGIC;
  signal \counter_reg[12]_i_1_n_5\ : STD_LOGIC;
  signal \counter_reg[12]_i_1_n_6\ : STD_LOGIC;
  signal \counter_reg[12]_i_1_n_7\ : STD_LOGIC;
  signal \counter_reg[16]_i_1_n_1\ : STD_LOGIC;
  signal \counter_reg[16]_i_1_n_2\ : STD_LOGIC;
  signal \counter_reg[16]_i_1_n_3\ : STD_LOGIC;
  signal \counter_reg[16]_i_1_n_4\ : STD_LOGIC;
  signal \counter_reg[16]_i_1_n_5\ : STD_LOGIC;
  signal \counter_reg[16]_i_1_n_6\ : STD_LOGIC;
  signal \counter_reg[16]_i_1_n_7\ : STD_LOGIC;
  signal \counter_reg[4]_i_1_n_0\ : STD_LOGIC;
  signal \counter_reg[4]_i_1_n_1\ : STD_LOGIC;
  signal \counter_reg[4]_i_1_n_2\ : STD_LOGIC;
  signal \counter_reg[4]_i_1_n_3\ : STD_LOGIC;
  signal \counter_reg[4]_i_1_n_4\ : STD_LOGIC;
  signal \counter_reg[4]_i_1_n_5\ : STD_LOGIC;
  signal \counter_reg[4]_i_1_n_6\ : STD_LOGIC;
  signal \counter_reg[4]_i_1_n_7\ : STD_LOGIC;
  signal \counter_reg[8]_i_1_n_0\ : STD_LOGIC;
  signal \counter_reg[8]_i_1_n_1\ : STD_LOGIC;
  signal \counter_reg[8]_i_1_n_2\ : STD_LOGIC;
  signal \counter_reg[8]_i_1_n_3\ : STD_LOGIC;
  signal \counter_reg[8]_i_1_n_4\ : STD_LOGIC;
  signal \counter_reg[8]_i_1_n_5\ : STD_LOGIC;
  signal \counter_reg[8]_i_1_n_6\ : STD_LOGIC;
  signal \counter_reg[8]_i_1_n_7\ : STD_LOGIC;
  signal p_1_in : STD_LOGIC;
  signal \servo_pwm0_carry__0_i_1_n_0\ : STD_LOGIC;
  signal \servo_pwm0_carry__0_i_2_n_0\ : STD_LOGIC;
  signal \servo_pwm0_carry__0_i_3_n_0\ : STD_LOGIC;
  signal \servo_pwm0_carry__0_i_4_n_0\ : STD_LOGIC;
  signal \servo_pwm0_carry__0_i_5_n_0\ : STD_LOGIC;
  signal \servo_pwm0_carry__0_i_6_n_0\ : STD_LOGIC;
  signal \servo_pwm0_carry__0_i_7_n_0\ : STD_LOGIC;
  signal \servo_pwm0_carry__0_i_8_n_0\ : STD_LOGIC;
  signal \servo_pwm0_carry__0_n_0\ : STD_LOGIC;
  signal \servo_pwm0_carry__0_n_1\ : STD_LOGIC;
  signal \servo_pwm0_carry__0_n_2\ : STD_LOGIC;
  signal \servo_pwm0_carry__0_n_3\ : STD_LOGIC;
  signal \servo_pwm0_carry__1_i_1_n_0\ : STD_LOGIC;
  signal \servo_pwm0_carry__1_i_2_n_0\ : STD_LOGIC;
  signal \servo_pwm0_carry__1_i_3_n_0\ : STD_LOGIC;
  signal \servo_pwm0_carry__1_i_4_n_0\ : STD_LOGIC;
  signal \servo_pwm0_carry__1_i_5_n_0\ : STD_LOGIC;
  signal \servo_pwm0_carry__1_i_6_n_0\ : STD_LOGIC;
  signal \servo_pwm0_carry__1_i_7_n_0\ : STD_LOGIC;
  signal \servo_pwm0_carry__1_i_8_n_0\ : STD_LOGIC;
  signal \servo_pwm0_carry__1_n_0\ : STD_LOGIC;
  signal \servo_pwm0_carry__1_n_1\ : STD_LOGIC;
  signal \servo_pwm0_carry__1_n_2\ : STD_LOGIC;
  signal \servo_pwm0_carry__1_n_3\ : STD_LOGIC;
  signal \servo_pwm0_carry__2_i_1_n_0\ : STD_LOGIC;
  signal \servo_pwm0_carry__2_i_2_n_0\ : STD_LOGIC;
  signal \servo_pwm0_carry__2_i_3_n_0\ : STD_LOGIC;
  signal \servo_pwm0_carry__2_i_4_n_0\ : STD_LOGIC;
  signal \servo_pwm0_carry__2_i_5_n_0\ : STD_LOGIC;
  signal \servo_pwm0_carry__2_i_6_n_0\ : STD_LOGIC;
  signal \servo_pwm0_carry__2_i_7_n_0\ : STD_LOGIC;
  signal \servo_pwm0_carry__2_i_8_n_0\ : STD_LOGIC;
  signal \servo_pwm0_carry__2_n_1\ : STD_LOGIC;
  signal \servo_pwm0_carry__2_n_2\ : STD_LOGIC;
  signal \servo_pwm0_carry__2_n_3\ : STD_LOGIC;
  signal servo_pwm0_carry_i_1_n_0 : STD_LOGIC;
  signal servo_pwm0_carry_i_2_n_0 : STD_LOGIC;
  signal servo_pwm0_carry_i_3_n_0 : STD_LOGIC;
  signal servo_pwm0_carry_i_4_n_0 : STD_LOGIC;
  signal servo_pwm0_carry_i_5_n_0 : STD_LOGIC;
  signal servo_pwm0_carry_i_6_n_0 : STD_LOGIC;
  signal servo_pwm0_carry_i_7_n_0 : STD_LOGIC;
  signal servo_pwm0_carry_i_8_n_0 : STD_LOGIC;
  signal servo_pwm0_carry_n_0 : STD_LOGIC;
  signal servo_pwm0_carry_n_1 : STD_LOGIC;
  signal servo_pwm0_carry_n_2 : STD_LOGIC;
  signal servo_pwm0_carry_n_3 : STD_LOGIC;
  signal servo_pwm_i_1_n_0 : STD_LOGIC;
  signal \NLW_counter_reg[16]_i_1_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 to 3 );
  signal NLW_servo_pwm0_carry_O_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_servo_pwm0_carry__0_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_servo_pwm0_carry__1_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_servo_pwm0_carry__2_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  attribute ADDER_THRESHOLD : integer;
  attribute ADDER_THRESHOLD of \counter_reg[0]_i_2\ : label is 11;
  attribute ADDER_THRESHOLD of \counter_reg[12]_i_1\ : label is 11;
  attribute ADDER_THRESHOLD of \counter_reg[16]_i_1\ : label is 11;
  attribute ADDER_THRESHOLD of \counter_reg[4]_i_1\ : label is 11;
  attribute ADDER_THRESHOLD of \counter_reg[8]_i_1\ : label is 11;
  attribute COMPARATOR_THRESHOLD : integer;
  attribute COMPARATOR_THRESHOLD of servo_pwm0_carry : label is 11;
  attribute COMPARATOR_THRESHOLD of \servo_pwm0_carry__0\ : label is 11;
  attribute COMPARATOR_THRESHOLD of \servo_pwm0_carry__1\ : label is 11;
  attribute COMPARATOR_THRESHOLD of \servo_pwm0_carry__2\ : label is 11;
begin
\counter[0]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFA80000FFFFFFFF"
    )
        port map (
      I0 => counter_reg(14),
      I1 => \counter[0]_i_3_n_0\,
      I2 => \counter[0]_i_4_n_0\,
      I3 => counter_reg(15),
      I4 => \counter[0]_i_5_n_0\,
      I5 => rst_n,
      O => \counter[0]_i_1_n_0\
    );
\counter[0]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFCFFFCFFFCFEFC"
    )
        port map (
      I0 => counter_reg(8),
      I1 => counter_reg(11),
      I2 => counter_reg(12),
      I3 => counter_reg(9),
      I4 => counter_reg(7),
      I5 => counter_reg(6),
      O => \counter[0]_i_3_n_0\
    );
\counter[0]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FEEEEEEEEEEEEEEE"
    )
        port map (
      I0 => counter_reg(13),
      I1 => counter_reg(10),
      I2 => counter_reg(1),
      I3 => counter_reg(0),
      I4 => counter_reg(9),
      I5 => \counter[0]_i_7_n_0\,
      O => \counter[0]_i_4_n_0\
    );
\counter[0]_i_5\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8000"
    )
        port map (
      I0 => counter_reg(17),
      I1 => counter_reg(16),
      I2 => counter_reg(19),
      I3 => counter_reg(18),
      O => \counter[0]_i_5_n_0\
    );
\counter[0]_i_6\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => counter_reg(0),
      O => \counter[0]_i_6_n_0\
    );
\counter[0]_i_7\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8000"
    )
        port map (
      I0 => counter_reg(5),
      I1 => counter_reg(4),
      I2 => counter_reg(3),
      I3 => counter_reg(2),
      O => \counter[0]_i_7_n_0\
    );
\counter_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \counter_reg[0]_i_2_n_7\,
      Q => counter_reg(0),
      R => \counter[0]_i_1_n_0\
    );
\counter_reg[0]_i_2\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \counter_reg[0]_i_2_n_0\,
      CO(2) => \counter_reg[0]_i_2_n_1\,
      CO(1) => \counter_reg[0]_i_2_n_2\,
      CO(0) => \counter_reg[0]_i_2_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0001",
      O(3) => \counter_reg[0]_i_2_n_4\,
      O(2) => \counter_reg[0]_i_2_n_5\,
      O(1) => \counter_reg[0]_i_2_n_6\,
      O(0) => \counter_reg[0]_i_2_n_7\,
      S(3 downto 1) => counter_reg(3 downto 1),
      S(0) => \counter[0]_i_6_n_0\
    );
\counter_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \counter_reg[8]_i_1_n_5\,
      Q => counter_reg(10),
      R => \counter[0]_i_1_n_0\
    );
\counter_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \counter_reg[8]_i_1_n_4\,
      Q => counter_reg(11),
      R => \counter[0]_i_1_n_0\
    );
\counter_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \counter_reg[12]_i_1_n_7\,
      Q => counter_reg(12),
      R => \counter[0]_i_1_n_0\
    );
\counter_reg[12]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \counter_reg[8]_i_1_n_0\,
      CO(3) => \counter_reg[12]_i_1_n_0\,
      CO(2) => \counter_reg[12]_i_1_n_1\,
      CO(1) => \counter_reg[12]_i_1_n_2\,
      CO(0) => \counter_reg[12]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \counter_reg[12]_i_1_n_4\,
      O(2) => \counter_reg[12]_i_1_n_5\,
      O(1) => \counter_reg[12]_i_1_n_6\,
      O(0) => \counter_reg[12]_i_1_n_7\,
      S(3 downto 0) => counter_reg(15 downto 12)
    );
\counter_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \counter_reg[12]_i_1_n_6\,
      Q => counter_reg(13),
      R => \counter[0]_i_1_n_0\
    );
\counter_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \counter_reg[12]_i_1_n_5\,
      Q => counter_reg(14),
      R => \counter[0]_i_1_n_0\
    );
\counter_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \counter_reg[12]_i_1_n_4\,
      Q => counter_reg(15),
      R => \counter[0]_i_1_n_0\
    );
\counter_reg[16]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \counter_reg[16]_i_1_n_7\,
      Q => counter_reg(16),
      R => \counter[0]_i_1_n_0\
    );
\counter_reg[16]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \counter_reg[12]_i_1_n_0\,
      CO(3) => \NLW_counter_reg[16]_i_1_CO_UNCONNECTED\(3),
      CO(2) => \counter_reg[16]_i_1_n_1\,
      CO(1) => \counter_reg[16]_i_1_n_2\,
      CO(0) => \counter_reg[16]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \counter_reg[16]_i_1_n_4\,
      O(2) => \counter_reg[16]_i_1_n_5\,
      O(1) => \counter_reg[16]_i_1_n_6\,
      O(0) => \counter_reg[16]_i_1_n_7\,
      S(3 downto 0) => counter_reg(19 downto 16)
    );
\counter_reg[17]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \counter_reg[16]_i_1_n_6\,
      Q => counter_reg(17),
      R => \counter[0]_i_1_n_0\
    );
\counter_reg[18]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \counter_reg[16]_i_1_n_5\,
      Q => counter_reg(18),
      R => \counter[0]_i_1_n_0\
    );
\counter_reg[19]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \counter_reg[16]_i_1_n_4\,
      Q => counter_reg(19),
      R => \counter[0]_i_1_n_0\
    );
\counter_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \counter_reg[0]_i_2_n_6\,
      Q => counter_reg(1),
      R => \counter[0]_i_1_n_0\
    );
\counter_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \counter_reg[0]_i_2_n_5\,
      Q => counter_reg(2),
      R => \counter[0]_i_1_n_0\
    );
\counter_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \counter_reg[0]_i_2_n_4\,
      Q => counter_reg(3),
      R => \counter[0]_i_1_n_0\
    );
\counter_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \counter_reg[4]_i_1_n_7\,
      Q => counter_reg(4),
      R => \counter[0]_i_1_n_0\
    );
\counter_reg[4]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \counter_reg[0]_i_2_n_0\,
      CO(3) => \counter_reg[4]_i_1_n_0\,
      CO(2) => \counter_reg[4]_i_1_n_1\,
      CO(1) => \counter_reg[4]_i_1_n_2\,
      CO(0) => \counter_reg[4]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \counter_reg[4]_i_1_n_4\,
      O(2) => \counter_reg[4]_i_1_n_5\,
      O(1) => \counter_reg[4]_i_1_n_6\,
      O(0) => \counter_reg[4]_i_1_n_7\,
      S(3 downto 0) => counter_reg(7 downto 4)
    );
\counter_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \counter_reg[4]_i_1_n_6\,
      Q => counter_reg(5),
      R => \counter[0]_i_1_n_0\
    );
\counter_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \counter_reg[4]_i_1_n_5\,
      Q => counter_reg(6),
      R => \counter[0]_i_1_n_0\
    );
\counter_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \counter_reg[4]_i_1_n_4\,
      Q => counter_reg(7),
      R => \counter[0]_i_1_n_0\
    );
\counter_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \counter_reg[8]_i_1_n_7\,
      Q => counter_reg(8),
      R => \counter[0]_i_1_n_0\
    );
\counter_reg[8]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \counter_reg[4]_i_1_n_0\,
      CO(3) => \counter_reg[8]_i_1_n_0\,
      CO(2) => \counter_reg[8]_i_1_n_1\,
      CO(1) => \counter_reg[8]_i_1_n_2\,
      CO(0) => \counter_reg[8]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \counter_reg[8]_i_1_n_4\,
      O(2) => \counter_reg[8]_i_1_n_5\,
      O(1) => \counter_reg[8]_i_1_n_6\,
      O(0) => \counter_reg[8]_i_1_n_7\,
      S(3 downto 0) => counter_reg(11 downto 8)
    );
\counter_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \counter_reg[8]_i_1_n_6\,
      Q => counter_reg(9),
      R => \counter[0]_i_1_n_0\
    );
servo_pwm0_carry: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => servo_pwm0_carry_n_0,
      CO(2) => servo_pwm0_carry_n_1,
      CO(1) => servo_pwm0_carry_n_2,
      CO(0) => servo_pwm0_carry_n_3,
      CYINIT => '0',
      DI(3) => servo_pwm0_carry_i_1_n_0,
      DI(2) => servo_pwm0_carry_i_2_n_0,
      DI(1) => servo_pwm0_carry_i_3_n_0,
      DI(0) => servo_pwm0_carry_i_4_n_0,
      O(3 downto 0) => NLW_servo_pwm0_carry_O_UNCONNECTED(3 downto 0),
      S(3) => servo_pwm0_carry_i_5_n_0,
      S(2) => servo_pwm0_carry_i_6_n_0,
      S(1) => servo_pwm0_carry_i_7_n_0,
      S(0) => servo_pwm0_carry_i_8_n_0
    );
\servo_pwm0_carry__0\: unisim.vcomponents.CARRY4
     port map (
      CI => servo_pwm0_carry_n_0,
      CO(3) => \servo_pwm0_carry__0_n_0\,
      CO(2) => \servo_pwm0_carry__0_n_1\,
      CO(1) => \servo_pwm0_carry__0_n_2\,
      CO(0) => \servo_pwm0_carry__0_n_3\,
      CYINIT => '0',
      DI(3) => \servo_pwm0_carry__0_i_1_n_0\,
      DI(2) => \servo_pwm0_carry__0_i_2_n_0\,
      DI(1) => \servo_pwm0_carry__0_i_3_n_0\,
      DI(0) => \servo_pwm0_carry__0_i_4_n_0\,
      O(3 downto 0) => \NLW_servo_pwm0_carry__0_O_UNCONNECTED\(3 downto 0),
      S(3) => \servo_pwm0_carry__0_i_5_n_0\,
      S(2) => \servo_pwm0_carry__0_i_6_n_0\,
      S(1) => \servo_pwm0_carry__0_i_7_n_0\,
      S(0) => \servo_pwm0_carry__0_i_8_n_0\
    );
\servo_pwm0_carry__0_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => pulse_ticks(14),
      I1 => counter_reg(14),
      I2 => counter_reg(15),
      I3 => pulse_ticks(15),
      O => \servo_pwm0_carry__0_i_1_n_0\
    );
\servo_pwm0_carry__0_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => pulse_ticks(12),
      I1 => counter_reg(12),
      I2 => counter_reg(13),
      I3 => pulse_ticks(13),
      O => \servo_pwm0_carry__0_i_2_n_0\
    );
\servo_pwm0_carry__0_i_3\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => pulse_ticks(10),
      I1 => counter_reg(10),
      I2 => counter_reg(11),
      I3 => pulse_ticks(11),
      O => \servo_pwm0_carry__0_i_3_n_0\
    );
\servo_pwm0_carry__0_i_4\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => pulse_ticks(8),
      I1 => counter_reg(8),
      I2 => counter_reg(9),
      I3 => pulse_ticks(9),
      O => \servo_pwm0_carry__0_i_4_n_0\
    );
\servo_pwm0_carry__0_i_5\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => counter_reg(15),
      I1 => pulse_ticks(15),
      I2 => counter_reg(14),
      I3 => pulse_ticks(14),
      O => \servo_pwm0_carry__0_i_5_n_0\
    );
\servo_pwm0_carry__0_i_6\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => counter_reg(13),
      I1 => pulse_ticks(13),
      I2 => counter_reg(12),
      I3 => pulse_ticks(12),
      O => \servo_pwm0_carry__0_i_6_n_0\
    );
\servo_pwm0_carry__0_i_7\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => counter_reg(11),
      I1 => pulse_ticks(11),
      I2 => counter_reg(10),
      I3 => pulse_ticks(10),
      O => \servo_pwm0_carry__0_i_7_n_0\
    );
\servo_pwm0_carry__0_i_8\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => counter_reg(9),
      I1 => pulse_ticks(9),
      I2 => counter_reg(8),
      I3 => pulse_ticks(8),
      O => \servo_pwm0_carry__0_i_8_n_0\
    );
\servo_pwm0_carry__1\: unisim.vcomponents.CARRY4
     port map (
      CI => \servo_pwm0_carry__0_n_0\,
      CO(3) => \servo_pwm0_carry__1_n_0\,
      CO(2) => \servo_pwm0_carry__1_n_1\,
      CO(1) => \servo_pwm0_carry__1_n_2\,
      CO(0) => \servo_pwm0_carry__1_n_3\,
      CYINIT => '0',
      DI(3) => \servo_pwm0_carry__1_i_1_n_0\,
      DI(2) => \servo_pwm0_carry__1_i_2_n_0\,
      DI(1) => \servo_pwm0_carry__1_i_3_n_0\,
      DI(0) => \servo_pwm0_carry__1_i_4_n_0\,
      O(3 downto 0) => \NLW_servo_pwm0_carry__1_O_UNCONNECTED\(3 downto 0),
      S(3) => \servo_pwm0_carry__1_i_5_n_0\,
      S(2) => \servo_pwm0_carry__1_i_6_n_0\,
      S(1) => \servo_pwm0_carry__1_i_7_n_0\,
      S(0) => \servo_pwm0_carry__1_i_8_n_0\
    );
\servo_pwm0_carry__1_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"E"
    )
        port map (
      I0 => pulse_ticks(22),
      I1 => pulse_ticks(23),
      O => \servo_pwm0_carry__1_i_1_n_0\
    );
\servo_pwm0_carry__1_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"E"
    )
        port map (
      I0 => pulse_ticks(20),
      I1 => pulse_ticks(21),
      O => \servo_pwm0_carry__1_i_2_n_0\
    );
\servo_pwm0_carry__1_i_3\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => pulse_ticks(18),
      I1 => counter_reg(18),
      I2 => counter_reg(19),
      I3 => pulse_ticks(19),
      O => \servo_pwm0_carry__1_i_3_n_0\
    );
\servo_pwm0_carry__1_i_4\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => pulse_ticks(16),
      I1 => counter_reg(16),
      I2 => counter_reg(17),
      I3 => pulse_ticks(17),
      O => \servo_pwm0_carry__1_i_4_n_0\
    );
\servo_pwm0_carry__1_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => pulse_ticks(23),
      I1 => pulse_ticks(22),
      O => \servo_pwm0_carry__1_i_5_n_0\
    );
\servo_pwm0_carry__1_i_6\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => pulse_ticks(21),
      I1 => pulse_ticks(20),
      O => \servo_pwm0_carry__1_i_6_n_0\
    );
\servo_pwm0_carry__1_i_7\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => counter_reg(19),
      I1 => pulse_ticks(19),
      I2 => counter_reg(18),
      I3 => pulse_ticks(18),
      O => \servo_pwm0_carry__1_i_7_n_0\
    );
\servo_pwm0_carry__1_i_8\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => counter_reg(17),
      I1 => pulse_ticks(17),
      I2 => counter_reg(16),
      I3 => pulse_ticks(16),
      O => \servo_pwm0_carry__1_i_8_n_0\
    );
\servo_pwm0_carry__2\: unisim.vcomponents.CARRY4
     port map (
      CI => \servo_pwm0_carry__1_n_0\,
      CO(3) => p_1_in,
      CO(2) => \servo_pwm0_carry__2_n_1\,
      CO(1) => \servo_pwm0_carry__2_n_2\,
      CO(0) => \servo_pwm0_carry__2_n_3\,
      CYINIT => '0',
      DI(3) => \servo_pwm0_carry__2_i_1_n_0\,
      DI(2) => \servo_pwm0_carry__2_i_2_n_0\,
      DI(1) => \servo_pwm0_carry__2_i_3_n_0\,
      DI(0) => \servo_pwm0_carry__2_i_4_n_0\,
      O(3 downto 0) => \NLW_servo_pwm0_carry__2_O_UNCONNECTED\(3 downto 0),
      S(3) => \servo_pwm0_carry__2_i_5_n_0\,
      S(2) => \servo_pwm0_carry__2_i_6_n_0\,
      S(1) => \servo_pwm0_carry__2_i_7_n_0\,
      S(0) => \servo_pwm0_carry__2_i_8_n_0\
    );
\servo_pwm0_carry__2_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"E"
    )
        port map (
      I0 => pulse_ticks(30),
      I1 => pulse_ticks(31),
      O => \servo_pwm0_carry__2_i_1_n_0\
    );
\servo_pwm0_carry__2_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"E"
    )
        port map (
      I0 => pulse_ticks(28),
      I1 => pulse_ticks(29),
      O => \servo_pwm0_carry__2_i_2_n_0\
    );
\servo_pwm0_carry__2_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"E"
    )
        port map (
      I0 => pulse_ticks(26),
      I1 => pulse_ticks(27),
      O => \servo_pwm0_carry__2_i_3_n_0\
    );
\servo_pwm0_carry__2_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"E"
    )
        port map (
      I0 => pulse_ticks(24),
      I1 => pulse_ticks(25),
      O => \servo_pwm0_carry__2_i_4_n_0\
    );
\servo_pwm0_carry__2_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => pulse_ticks(31),
      I1 => pulse_ticks(30),
      O => \servo_pwm0_carry__2_i_5_n_0\
    );
\servo_pwm0_carry__2_i_6\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => pulse_ticks(29),
      I1 => pulse_ticks(28),
      O => \servo_pwm0_carry__2_i_6_n_0\
    );
\servo_pwm0_carry__2_i_7\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => pulse_ticks(27),
      I1 => pulse_ticks(26),
      O => \servo_pwm0_carry__2_i_7_n_0\
    );
\servo_pwm0_carry__2_i_8\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => pulse_ticks(25),
      I1 => pulse_ticks(24),
      O => \servo_pwm0_carry__2_i_8_n_0\
    );
servo_pwm0_carry_i_1: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => pulse_ticks(6),
      I1 => counter_reg(6),
      I2 => counter_reg(7),
      I3 => pulse_ticks(7),
      O => servo_pwm0_carry_i_1_n_0
    );
servo_pwm0_carry_i_2: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => pulse_ticks(4),
      I1 => counter_reg(4),
      I2 => counter_reg(5),
      I3 => pulse_ticks(5),
      O => servo_pwm0_carry_i_2_n_0
    );
servo_pwm0_carry_i_3: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => pulse_ticks(2),
      I1 => counter_reg(2),
      I2 => counter_reg(3),
      I3 => pulse_ticks(3),
      O => servo_pwm0_carry_i_3_n_0
    );
servo_pwm0_carry_i_4: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => pulse_ticks(0),
      I1 => counter_reg(0),
      I2 => counter_reg(1),
      I3 => pulse_ticks(1),
      O => servo_pwm0_carry_i_4_n_0
    );
servo_pwm0_carry_i_5: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => counter_reg(7),
      I1 => pulse_ticks(7),
      I2 => counter_reg(6),
      I3 => pulse_ticks(6),
      O => servo_pwm0_carry_i_5_n_0
    );
servo_pwm0_carry_i_6: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => counter_reg(5),
      I1 => pulse_ticks(5),
      I2 => counter_reg(4),
      I3 => pulse_ticks(4),
      O => servo_pwm0_carry_i_6_n_0
    );
servo_pwm0_carry_i_7: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => counter_reg(3),
      I1 => pulse_ticks(3),
      I2 => counter_reg(2),
      I3 => pulse_ticks(2),
      O => servo_pwm0_carry_i_7_n_0
    );
servo_pwm0_carry_i_8: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => counter_reg(1),
      I1 => pulse_ticks(1),
      I2 => counter_reg(0),
      I3 => pulse_ticks(0),
      O => servo_pwm0_carry_i_8_n_0
    );
servo_pwm_i_1: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => p_1_in,
      I1 => rst_n,
      O => servo_pwm_i_1_n_0
    );
servo_pwm_reg: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => servo_pwm_i_1_n_0,
      Q => servo_pwm,
      R => '0'
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix is
  port (
    clk : in STD_LOGIC;
    rst_n : in STD_LOGIC;
    pulse_ticks : in STD_LOGIC_VECTOR ( 31 downto 0 );
    servo_pwm : out STD_LOGIC
  );
  attribute NotValidForBitStream : boolean;
  attribute NotValidForBitStream of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is true;
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is "dispenser_servo_pwm_0_0,servo_pwm,{}";
  attribute DowngradeIPIdentifiedWarnings : string;
  attribute DowngradeIPIdentifiedWarnings of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is "yes";
  attribute IP_DEFINITION_SOURCE : string;
  attribute IP_DEFINITION_SOURCE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is "module_ref";
  attribute X_CORE_INFO : string;
  attribute X_CORE_INFO of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is "servo_pwm,Vivado 2023.1";
end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix;

architecture STRUCTURE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix is
  attribute X_INTERFACE_INFO : string;
  attribute X_INTERFACE_INFO of clk : signal is "xilinx.com:signal:clock:1.0 clk CLK";
  attribute X_INTERFACE_PARAMETER : string;
  attribute X_INTERFACE_PARAMETER of clk : signal is "XIL_INTERFACENAME clk, FREQ_HZ 50000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN dispenser_processing_system7_0_0_FCLK_CLK0, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of rst_n : signal is "xilinx.com:signal:reset:1.0 rst_n RST";
  attribute X_INTERFACE_PARAMETER of rst_n : signal is "XIL_INTERFACENAME rst_n, POLARITY ACTIVE_LOW, INSERT_VIP 0";
begin
inst: entity work.decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_servo_pwm
     port map (
      clk => clk,
      pulse_ticks(31 downto 0) => pulse_ticks(31 downto 0),
      rst_n => rst_n,
      servo_pwm => servo_pwm
    );
end STRUCTURE;
