
-- Author: Group 24, Alexandra Secara, Sarah Li

library ieee;
use ieee.std_logic_1164.all;

-- Full adder (1 bit) design, will take in two binary values (INPUT_A, INPUT_B) as well as a carry in (CARRY_IN) value. 
-- It will then output the carry output (FULL_ADDER_CARRY_OUTPUT) and the sum output (FULL_ADDER_SUM_OUTPUT).

entity full_adder_1bit is
port (
	INPUT_A, INPUT_B	      : in std_logic;
	CARRY_IN                : in std_logic;
	FULL_ADDER_CARRY_OUTPUT : out std_logic;
	FULL_ADDER_SUM_OUTPUT   : out std_logic
);

end full_adder_1bit;

architecture adder_logic of full_adder_1bit is

begin

FULL_ADDER_CARRY_OUTPUT <= ((INPUT_A AND INPUT_B) OR ((INPUT_A XOR INPUT_B) AND CARRY_IN));	-- Computation of the carry out, following the schematic in the manual (FULL_ADDER_CARRY_OUTPUT).  
FULL_ADDER_SUM_OUTPUT <= ((INPUT_A XOR INPUT_B) XOR CARRY_IN);											-- Computation of the sum output following the schematic in the manual (FULL_ADDER_SUM_OUTPUT).

end adder_logic;

