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
-- CREATED		"Sun Dec 07 17:11:33 2025"

LIBRARY ieee;
USE ieee.std_logic_1164.all; 

LIBRARY work;

ENTITY ALU1bit IS 
	PORT
	(
		A :  IN  STD_LOGIC;
		B :  IN  STD_LOGIC;
		S0 :  IN  STD_LOGIC;
		S1 :  IN  STD_LOGIC;
		CinAdd :  IN  STD_LOGIC;
		CinSub :  IN  STD_LOGIC;
		S2 :  IN  STD_LOGIC;
		AddCarry :  OUT  STD_LOGIC;
		SubCarry :  OUT  STD_LOGIC;
		Output :  OUT  STD_LOGIC;
		Slt_C :  OUT  STD_LOGIC
	);
END ALU1bit;

ARCHITECTURE bdf_type OF ALU1bit IS 

COMPONENT mux4to1
	PORT(I3 : IN STD_LOGIC;
		 I2 : IN STD_LOGIC;
		 I1 : IN STD_LOGIC;
		 I0 : IN STD_LOGIC;
		 S1 : IN STD_LOGIC;
		 S0 : IN STD_LOGIC;
		 Y : OUT STD_LOGIC
	);
END COMPONENT;

COMPONENT fullsubtractor
	PORT(A : IN STD_LOGIC;
		 B : IN STD_LOGIC;
		 Cin : IN STD_LOGIC;
		 S : OUT STD_LOGIC;
		 Cout : OUT STD_LOGIC
	);
END COMPONENT;

COMPONENT mu2to1
	PORT(I0 : IN STD_LOGIC;
		 I1 : IN STD_LOGIC;
		 S : IN STD_LOGIC;
		 Y : OUT STD_LOGIC
	);
END COMPONENT;

COMPONENT fulladder
	PORT(A : IN STD_LOGIC;
		 B : IN STD_LOGIC;
		 Cin : IN STD_LOGIC;
		 S : OUT STD_LOGIC;
		 Cout : OUT STD_LOGIC
	);
END COMPONENT;

SIGNAL	SYNTHESIZED_WIRE_0 :  STD_LOGIC;
SIGNAL	SYNTHESIZED_WIRE_1 :  STD_LOGIC;
SIGNAL	SYNTHESIZED_WIRE_2 :  STD_LOGIC;
SIGNAL	SYNTHESIZED_WIRE_3 :  STD_LOGIC;
SIGNAL	SYNTHESIZED_WIRE_4 :  STD_LOGIC;
SIGNAL	SYNTHESIZED_WIRE_5 :  STD_LOGIC;
SIGNAL	SYNTHESIZED_WIRE_6 :  STD_LOGIC;


BEGIN 
SYNTHESIZED_WIRE_4 <= '1';



b2v_inst : mux4to1
PORT MAP(I3 => SYNTHESIZED_WIRE_0,
		 I2 => SYNTHESIZED_WIRE_1,
		 I1 => SYNTHESIZED_WIRE_2,
		 I0 => SYNTHESIZED_WIRE_3,
		 S1 => S0,
		 S0 => S1,
		 Y => SYNTHESIZED_WIRE_5);


SYNTHESIZED_WIRE_1 <= A AND B;


b2v_inst1200 : fullsubtractor
PORT MAP(A => A,
		 B => B,
		 Cin => CinSub,
		 S => SYNTHESIZED_WIRE_2,
		 Cout => SubCarry);


b2v_inst1201 : fullsubtractor
PORT MAP(A => A,
		 B => B,
		 Cin => SYNTHESIZED_WIRE_4,
		 S => SYNTHESIZED_WIRE_6,
		 Cout => Slt_C);


SYNTHESIZED_WIRE_0 <= B OR A;


b2v_inst3 : mu2to1
PORT MAP(I0 => SYNTHESIZED_WIRE_5,
		 I1 => SYNTHESIZED_WIRE_6,
		 S => S2,
		 Y => Output);



b2v_inst5 : fulladder
PORT MAP(A => A,
		 B => B,
		 Cin => CinAdd,
		 S => SYNTHESIZED_WIRE_3,
		 Cout => AddCarry);


END bdf_type;