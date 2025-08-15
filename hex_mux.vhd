
-- Author: Group 24, Alexandra Secara, Sarah Li

library ieee;
use ieee.std_logic_1164.all;

-- 4 to 1 mux, will take in four inputs and two select inputs, the mux will produce one output.


entity hex_mux is
port (
	hex_num3,hex_num2,hex_num1,hex_num0 : in std_logic_vector(3 downto 0);
	mux_select                          : in std_logic_vector(1 downto 0);
	hex_out                             : out std_logic_vector(3 downto 0) -- The hex output.
);

end hex_mux;

architecture mux_logic of hex_mux is

begin

-- For the multiplexing of four hex input busses:

with mux_select(1 downto 0) select
hex_out <= hex_num0 when "00",							-- When the select inputs are 00, the hex_num0 input is the output of the mux (hex_out).
		     hex_num1 when "01",							-- When the select inputs are 01, the hex_num1 input is the output of the mux (hex_out).
			  hex_num2 when "10",							-- When the select inputs are 10, the hex_num2 input is the output of the mux (hex_out).
			  hex_num3 when "11";							-- When the select inputs are 11, the hex_num3 input is the output of the mux (hex_out).
			  
end mux_logic;

