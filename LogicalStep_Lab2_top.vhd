
-- Author: Group 24, Alexandra Secara, Sarah Li

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity LogicalStep_Lab2_top is port (
   clkin_50			: in	std_logic;							-- The clock input.
	pb_n				: in	std_logic_vector(3 downto 0); -- The 4 push buttons (3 downto 0).
 	sw   				: in  std_logic_vector(7 downto 0); -- The switch inputs
   leds				: out std_logic_vector(7 downto 0); -- for displaying the switch content
   seg7_data 		: out std_logic_vector(6 downto 0); -- 7-bit outputs to a 7-segment
	seg7_char1  	: out	std_logic;				    		-- seg7 digit1 selector
	seg7_char2  	: out	std_logic				    		-- seg7 digit2 selector
	
); 
end LogicalStep_Lab2_top;

architecture SimpleCircuit of LogicalStep_Lab2_top is
--
-- Components Used ---
------------------------------------------------------------------- 
  component SevenSegment port (
   hex   		:  in  std_logic_vector(3 downto 0);   -- The 4 bit data to be displayed
   sevenseg 	:  out std_logic_vector(6 downto 0)    -- 7-bit outputs to a 7-segment
   ); 
   end component;
	
	component segment7_mux port (
			clk			: in std_logic := '0';					-- The clock input.
			DIN2			: in std_logic_vector(6 downto 0);
			DIN1			: in std_logic_vector(6 downto 0);
			DOUT			: out std_logic_vector(6 downto 0);
			DIG2			: out std_logic;
			DIG1			: out std_logic
	);
	end component;
	
	component Logical_Processor port (
	logic_in0, logic_in1 						: in std_logic_vector(3 downto 0); -- The two input hex values.
	pb                         				: in std_logic_vector(1 downto 0); -- The two push button inputs (pb(1) and pb(0)). These allow for the selection of different logical operators. 
	logic_out                             	: out std_logic_vector(3 downto 0) -- The 4 output LEDS (led(3), led(2), led(1), and led(0)). 
	);
	end component;
	
	component PB_Inverters port (
	pb_n : IN std_logic_vector(3 downto 0);	-- The four push button inputs (pb(3), pb(2), pb(1) and pb(0)). 
	pb   : OUT std_logic_vector(3 downto 0)	-- The four inverted push button outputs (pb(3), pb(2), pb(1) and pb(0)). Allows for the logic to be ACTIVE HIGH. 
	);
	end component;
	
	component full_adder_4bit port (
	INPUT_A, INPUT_B	      : in std_logic_vector(3 downto 0);	-- The 2 hex inputs to the to full 4-bit adder.
	CARRY_IN                : in std_logic;							-- The carry in input to the full 4-bit adder.
	SUM							: out std_logic_vector(3 downto 0); -- The sum output; each of its 4 bits corresponds to the sum output of each single bit full adder.
	CARRY_OUT					: out std_logic							-- The carry out output is the carry out output of the very last single bit full adder.
	);
	end component;
	
	component mux_2_to_1 port (
	hex, input_mux	 : in std_logic_vector(3 downto 0); -- The hex input is either 1 or 0. The input_mux is the carry out output from the full 4-bit adder, concatenated with "000".
	selec_t         : in std_logic;                    -- Select input for the 2-to-1 mux. Changes output of mux.
	output		    : out std_logic_vector(3 downto 0) -- The output of the mux is the hex input if the select input is 0, and the output of the mux is the input_mux if the select input is 1.
	);
	end component;
	
	
-- Create any signals, or temporary variables to be used
--
-- std_logic_vector is a signal which can be used for logic operations such as OR, AND, NOT, XOR
--
	signal hex_A		: std_logic_vector(3 downto 0); -- hex_A and hex_B are used as inputs to the full 4-bit adder, the 2-to-1 mux, and in the logical processor.
	signal hex_B      : std_logic_vector(3 downto 0); 
	
	signal seg7_A     : std_logic_vector(6 downto 0); -- seg7_A and seg7_B are the 7-bit outputs to the 7-segment display. 
	signal seg7_B     : std_logic_vector(6 downto 0);
	
	signal pb			: std_logic_vector(3 downto 0); -- All push buttons are used in PB_inverters.vhd to invert all push buttons, to set the board to be ACTIVE HIGH. pb(0) and pb(1) are used
	                                                  -- in the logical processor function to control LEDs based on the values of pb(0) and pb(1). pb(2) is used in the 2-to-1 mux to control the
																	  -- output based on the value of pb(2).
																	  
	signal CARRY_OUT	: std_logic;                    -- This is the final output of the full 4-bit adder.
	
	signal SUM        : std_logic_vector(3 downto 0); -- This is the input to the 2-to-1 mux, as well as the output of the full 4-bit adder.
	
	signal concat     : std_logic_vector(3 downto 0); -- This is the value of the carry out from the full 4-bit adder, but concatenated with "000". This is used as an input to one instance of 
	                                                  -- the 2-to-1 mux.
	
	signal output_A   : std_logic_vector(3 downto 0); -- output_A and output_B are outputs of the 2-to-1 mux and inputs to the SevenSegment function.
	signal output_B   : std_logic_vector(3 downto 0);
	
	
-- Here the circuit begins

begin

	hex_A <= sw(3 downto 0);	-- hex_A and hex_B are assigned to their respective switches on the board. This allows us to create several combinations of hexdecimal numbers.
	hex_B <= sw(7 downto 4);
	
	concat <= "000" & CARRY_OUT; -- concat allows us to concatenate "000" and the carry out (CARRY_OUT) output of the full 4-bit adder. concat is then assigned to be the concatenation
										  -- of these two signals. 
	
-- COMPONENT HOOKUP
--
-- Create instances in order to generate the seven segment coding. 

	INST1: SevenSegment port map(output_A, seg7_A);																-- Instance of SevenSegment function, takes in output_A and seg7_A. 
	INST2: SevenSegment port map(output_B, seg7_B);																-- Instance of SevenSegment function, takes in output_B and seg7_B.
	INST3: segment7_mux port map(clkin_50, seg7_A, seg7_B, seg7_data, seg7_char2, seg7_char1);	-- Instance of the segment7_mux function.
	INST4: PB_Inverters port map(pb_n, pb);																		-- Instance of PB_Interverters function, takes in pb_n and outputs pb.
	INST5: Logical_Processor port map(hex_A, hex_B, pb(1 downto 0), leds(3 downto 0));				-- Instance of Logical_Processor function, takes in hex_A, hex_B, pb(1 downto 0, and leds(3 downto 0).
	INST6: full_adder_4bit port map(hex_A, hex_B, '0', SUM, CARRY_OUT);									-- Instance of full_adder_4bit function, takes 	in hex_A, hex_B, '0', SUM, and CARRY_OUT.
	INST7: mux_2_to_1 port map(hex_B, concat, pb(2), output_B);												-- Instance of mux_2_to_1, takes in hex_B, concat, pb(2), and output_B.
	INST8: mux_2_to_1 port map(hex_A, SUM, pb(2), output_A);													-- Instance of mux_2_to_1, takes in hex_A, SUM, pb(2), output_A.

 
end SimpleCircuit;

