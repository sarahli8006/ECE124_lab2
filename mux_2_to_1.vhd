
-- Author: Group 24, Alexandra Secara, Sarah Li

library ieee;
use ieee.std_logic_1164.all;

-- 2 to 1 mux, will take in two inputs and one select input, the mux will produce one output.

entity mux_2_to_1 IS
port (

hex, input_mux	 : in std_logic_vector(3 downto 0);
selec_t         : in std_logic;
output		    : out std_logic_vector(3 downto 0)

);

end mux_2_to_1;

architecture mux_logic of mux_2_to_1 is 

begin

with selec_t select 
output <=  hex when '0',  			-- When the select input is equal to 0, the hex input is the output of the mux.
           input_mux when '1';	-- When the select input is equal to 1, the input_mux input is the output of the mux. 


end mux_logic;