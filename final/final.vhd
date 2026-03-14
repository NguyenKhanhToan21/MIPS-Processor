-- Copyright (C) 1991-2013 Altera Corporation
-- Your use of Altera Corporation's design tools, logic functions 
-- and other software and tools, and its AMPP partner logic 
-- functions, and any output files from any of the foregoing 
-- (including device programming or simulation files), and any 
-- associated documentation or information are expressly subject 
-- to the terms and conditions of the Altera Program License 
-- Subscription Agreement, Altera MegaCore Function License 
-- Agreement, or other applicable license agreement, including, 
-- without limitation, that your use is for the sole purpose of 
-- programming logic devices manufactured by Altera and sold by 
-- Altera or its authorized distributors.  Please refer to the 
-- applicable agreement for further details.

-- PROGRAM		"Quartus II 64-Bit"
-- VERSION		"Version 13.0.1 Build 232 06/12/2013 Service Pack 1 SJ Web Edition"
-- CREATED		"Mon Dec 08 20:48:46 2025"

LIBRARY ieee;
USE ieee.std_logic_1164.all; 

LIBRARY work;

ENTITY final IS 
	PORT
	(
		CLK :  IN  STD_LOGIC;
		I :  IN  STD_LOGIC_VECTOR(31 DOWNTO 0);
		IF0 :  OUT  STD_LOGIC;
		OUTPUT :  OUT  STD_LOGIC_VECTOR(31 DOWNTO 0)
	);
END final;

ARCHITECTURE bdf_type OF final IS 

COMPONENT rf832
	PORT(WE : IN STD_LOGIC;
		 REA : IN STD_LOGIC;
		 REB : IN STD_LOGIC;
		 CLK : IN STD_LOGIC;
		 ARA : IN STD_LOGIC_VECTOR(2 DOWNTO 0);
		 ARB : IN STD_LOGIC_VECTOR(2 DOWNTO 0);
		 AWA : IN STD_LOGIC_VECTOR(2 DOWNTO 0);
		 I : IN STD_LOGIC_VECTOR(31 DOWNTO 0);
		 OA : OUT STD_LOGIC_VECTOR(31 DOWNTO 0);
		 OB : OUT STD_LOGIC_VECTOR(31 DOWNTO 0)
	);
END COMPONENT;

COMPONENT control
	PORT(Op : IN STD_LOGIC_VECTOR(5 DOWNTO 0);
		 ALUOp1 : OUT STD_LOGIC;
		 RegDst : OUT STD_LOGIC;
		 MemtoReg : OUT STD_LOGIC;
		 MemRead : OUT STD_LOGIC;
		 MemWrite : OUT STD_LOGIC;
		 ALUSrc : OUT STD_LOGIC;
		 RegWrite : OUT STD_LOGIC;
		 ALUOp0 : OUT STD_LOGIC;
		 Branch : OUT STD_LOGIC
	);
END COMPONENT;

COMPONENT alu32
	PORT(S0 : IN STD_LOGIC;
		 S1 : IN STD_LOGIC;
		 S2 : IN STD_LOGIC;
		 A : IN STD_LOGIC_VECTOR(31 DOWNTO 0);
		 B : IN STD_LOGIC_VECTOR(31 DOWNTO 0);
		 IF0 : OUT STD_LOGIC;
		 Y : OUT STD_LOGIC_VECTOR(31 DOWNTO 0)
	);
END COMPONENT;

COMPONENT mux32to1
	PORT(S : IN STD_LOGIC;
		 A : IN STD_LOGIC_VECTOR(31 DOWNTO 0);
		 B : IN STD_LOGIC_VECTOR(31 DOWNTO 0);
		 Y : OUT STD_LOGIC_VECTOR(31 DOWNTO 0)
	);
END COMPONENT;

COMPONENT mux2to1_3bit
	PORT(S : IN STD_LOGIC;
		 I0 : IN STD_LOGIC_VECTOR(2 DOWNTO 0);
		 I1 : IN STD_LOGIC_VECTOR(2 DOWNTO 0);
		 Y : OUT STD_LOGIC_VECTOR(2 DOWNTO 0)
	);
END COMPONENT;

COMPONENT alucontrol
	PORT(ALUop : IN STD_LOGIC_VECTOR(1 DOWNTO 0);
		 I : IN STD_LOGIC_VECTOR(5 DOWNTO 0);
		 S2 : OUT STD_LOGIC;
		 S0 : OUT STD_LOGIC;
		 S1 : OUT STD_LOGIC
	);
END COMPONENT;

SIGNAL	A :  STD_LOGIC_VECTOR(31 DOWNTO 0);
SIGNAL	ALUSrc :  STD_LOGIC;
SIGNAL	B :  STD_LOGIC_VECTOR(31 DOWNTO 0);
SIGNAL	Branch :  STD_LOGIC;
SIGNAL	gdfx_temp0 :  STD_LOGIC_VECTOR(1 DOWNTO 0);
SIGNAL	MemRead :  STD_LOGIC;
SIGNAL	MemtoReg :  STD_LOGIC;
SIGNAL	MemWrite :  STD_LOGIC;
SIGNAL	O :  STD_LOGIC_VECTOR(31 DOWNTO 0);
SIGNAL	RegDst :  STD_LOGIC;
SIGNAL	RegWrite :  STD_LOGIC;
SIGNAL	SYNTHESIZED_WIRE_13 :  STD_LOGIC;
SIGNAL	SYNTHESIZED_WIRE_2 :  STD_LOGIC_VECTOR(2 DOWNTO 0);
SIGNAL	SYNTHESIZED_WIRE_3 :  STD_LOGIC_VECTOR(31 DOWNTO 0);
SIGNAL	SYNTHESIZED_WIRE_4 :  STD_LOGIC;
SIGNAL	SYNTHESIZED_WIRE_5 :  STD_LOGIC;
SIGNAL	SYNTHESIZED_WIRE_6 :  STD_LOGIC;
SIGNAL	SYNTHESIZED_WIRE_7 :  STD_LOGIC_VECTOR(31 DOWNTO 0);
SIGNAL	SYNTHESIZED_WIRE_8 :  STD_LOGIC_VECTOR(31 DOWNTO 0);
SIGNAL	SYNTHESIZED_WIRE_14 :  STD_LOGIC_VECTOR(31 DOWNTO 0);
SIGNAL	SYNTHESIZED_WIRE_10 :  STD_LOGIC_VECTOR(31 DOWNTO 0);
SIGNAL	SYNTHESIZED_WIRE_12 :  STD_LOGIC_VECTOR(31 DOWNTO 0);


BEGIN 
OUTPUT <= SYNTHESIZED_WIRE_3;
SYNTHESIZED_WIRE_13 <= '1';



b2v_inst : rf832
PORT MAP(WE => RegWrite,
		 REA => SYNTHESIZED_WIRE_13,
		 REB => SYNTHESIZED_WIRE_13,
		 CLK => CLK,
		 ARA => I(23 DOWNTO 21),
		 ARB => I(18 DOWNTO 16),
		 AWA => SYNTHESIZED_WIRE_2,
		 I => SYNTHESIZED_WIRE_3,
		 OA => SYNTHESIZED_WIRE_7,
		 OB => SYNTHESIZED_WIRE_14);




b2v_inst13 : control
PORT MAP(Op => I(31 DOWNTO 26),
		 ALUOp1 => gdfx_temp0(1),
		 RegDst => RegDst,
		 MemtoReg => MemtoReg,
		 MemRead => MemRead,
		 MemWrite => MemWrite,
		 ALUSrc => ALUSrc,
		 RegWrite => RegWrite,
		 ALUOp0 => gdfx_temp0(0));


b2v_inst14 : alu32
PORT MAP(S0 => SYNTHESIZED_WIRE_4,
		 S1 => SYNTHESIZED_WIRE_5,
		 S2 => SYNTHESIZED_WIRE_6,
		 A => SYNTHESIZED_WIRE_7,
		 B => SYNTHESIZED_WIRE_8,
		 IF0 => IF0,
		 Y => O);



b2v_inst4 : rf832
PORT MAP(WE => MemWrite,
		 REA => MemRead,
		 CLK => CLK,
		 ARA => O(2 DOWNTO 0),
		 AWA => O(2 DOWNTO 0),
		 I => SYNTHESIZED_WIRE_14,
		 OA => SYNTHESIZED_WIRE_10);


b2v_inst5 : mux32to1
PORT MAP(S => MemtoReg,
		 A => O,
		 B => SYNTHESIZED_WIRE_10,
		 Y => SYNTHESIZED_WIRE_3);


b2v_inst6 : mux32to1
PORT MAP(S => ALUSrc,
		 A => SYNTHESIZED_WIRE_14,
		 B => SYNTHESIZED_WIRE_12,
		 Y => SYNTHESIZED_WIRE_8);


b2v_inst7 : mux2to1_3bit
PORT MAP(S => RegDst,
		 I0 => I(18 DOWNTO 16),
		 I1 => I(13 DOWNTO 11),
		 Y => SYNTHESIZED_WIRE_2);


b2v_inst8 : mux32to1
PORT MAP(S => I(15),
		 A => A,
		 B => B,
		 Y => SYNTHESIZED_WIRE_12);


b2v_inst9 : alucontrol
PORT MAP(ALUop => gdfx_temp0,
		 I => I(5 DOWNTO 0),
		 S2 => SYNTHESIZED_WIRE_4,
		 S0 => SYNTHESIZED_WIRE_5,
		 S1 => SYNTHESIZED_WIRE_6);


A(31 DOWNTO 16) <= "1111111111111111";
B(31 DOWNTO 16) <= "0000000000000000";
END bdf_type;