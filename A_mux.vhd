
-- Author: Group 24, Alexandra Secara, Sarah Li

library ieee;
use ieee.std_logic_1164.all;


entity A_mux IS

port (

hex_A, sum_A : in std_logic_vector(3 downto 0);
selec_A      : in std_logic;
output_A		 : out std_logic_vector(3 downto 0)

);

end A_mux;

architecture mux_logic of A_mux is 

begin

with selec_A select 
output_A <=  hex_A when '0',
				sum_A when '1';


end mux_logic;