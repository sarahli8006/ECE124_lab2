
-- Author: Group 24, Alexandra Secara, Sarah Li

library ieee;
use ieee.std_logic_1164.all;


entity full_adder_4bit is
port (
	INPUT_A, INPUT_B	      : in std_logic_vector(3 downto 0);
	CARRY_IN                : in std_logic;
	SUM							: out std_logic_vector(3 downto 0);
	CARRY_OUT					: out std_logic
);

end full_adder_4bit;

architecture daisy_chain of full_adder_4bit is

-- Below, a component of the full adder (1 bit) design is defined in order to make the daisy chain to create a 4 bit full adder.

component full_adder_1bit port (
	INPUT_A, INPUT_B	      : in std_logic;
	CARRY_IN                : in std_logic;
	FULL_ADDER_SUM_OUTPUT   : out std_logic;
	FULL_ADDER_CARRY_OUTPUT : out std_logic
	);
	end component;
	
-- Three carry in signals are defined in order to send the corresponding carry in to the next component (1 bit full adder) of the daisy chain. 
	signal CARRY_IN1 : std_logic;
	signal CARRY_IN2 : std_logic;
	signal CARRY_IN3 : std_logic;

-- The daisy chain is depicted below, it is defined using instances of the full_adder_1bit component. The carry in signals are passed from instance to instance in order to link the daisy chain. 	
	
begin

INST1: full_adder_1bit port map(INPUT_A(0), INPUT_B(0), CARRY_IN, SUM(0), CARRY_IN1);
INST2: full_adder_1bit port map(INPUT_A(1), INPUT_B(1), CARRY_IN1, SUM(1), CARRY_IN2);
INST3: full_adder_1bit port map(INPUT_A(2), INPUT_B(2), CARRY_IN2, SUM(2), CARRY_IN3);
INST4: full_adder_1bit port map(INPUT_A(3), INPUT_B(3), CARRY_IN3, SUM(3), CARRY_OUT);

end daisy_chain;