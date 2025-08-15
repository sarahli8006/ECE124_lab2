
-- Author: Group 24, Alexandra Secara, Sarah Li

library ieee;
use ieee.std_logic_1164.all;

-- The board is initially ACTIVE LOW. The following PB_Inverters function allows us to set it to be ACTIVE HIGH. The function takes in four inputs: pb_n(3), pb_n(2), pb_n(1) and pb_n(0).
-- The inputs will then be inverted. Then, pb(3), pb(2), pb(1) and pb(0) are outputted. 

ENTITY PB_Inverters IS
	PORT
	(
		pb_n : IN std_logic_vector(3 downto 0);
		pb : OUT std_logic_vector(3 downto 0)
	);
END PB_Inverters;

ARCHITECTURE gates of PB_Inverters IS

BEGIN

pb <= not(pb_n);		-- Inverting pb_n(3 downto 0). This is done so that the logic is set to be ACTIVE HIGH. 


END gates;