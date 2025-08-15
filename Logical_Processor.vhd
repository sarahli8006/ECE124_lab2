
-- Author: Group 24, Alexandra Secara, Sarah Li

library ieee;
use ieee.std_logic_1164.all;

-- Logical Processor takes in four inputs: two hex values (logic_in0, logic_in1), pb(1) and pb(0). When the push buttons are selected, the corresponding logic gates are selected. 
-- The result of the logical operations of the hex values are shown on leds(3 downto 0) (logic_out). 

entity Logical_Processor is
port (
	logic_in0, logic_in1 						: in std_logic_vector(3 downto 0);
	pb				                          	: in std_logic_vector(1 downto 0);
	logic_out                             	: out std_logic_vector(3 downto 0) -- The LED output
);

end Logical_Processor;

architecture pb_gate_logic of Logical_Processor is

begin

with pb(1 downto 0) select
logic_out <= (logic_in0 AND logic_in1) when "00",		-- When pb(1) and pb(0) are both 0, the logic operation is AND (hex_A AND hex_B).
		     (logic_in0 OR logic_in1) when "01",			-- When pb(1) is 0 and pb(0) is 1, the logic operation is OR (hex_A OR hex_B).
			  (logic_in0 XOR logic_in1) when "10",			-- When pb(1) is 1 and pb(0) is 0, the logic operation is XOR (hex_A XOR hex_B).
			  (logic_in0 XNOR logic_in1) when "11";		-- When pb(1) is 1 and pb(0) is 1, the logic operation is XNOR (hex_A XNOR hex_B).
			  
end pb_gate_logic;
