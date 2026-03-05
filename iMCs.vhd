library ieee;
use ieee.std_logic_1164.all;

entity iMCs is
	port (
		input  : in  std_logic_vector(127 downto 0);
		output : out std_logic_vector(127 downto 0)
	);
end iMCs;

architecture rtl of iMCs is
	
begin
	mix_columns_inst0 : entity work.iMC
		port map(
			input  => input(31 downto 0),
			output => output(31 downto 0)
		);
	mix_columns_inst1 : entity work.iMC
		port map(
			input  => input(63 downto 32),
			output => output(63 downto 32)
		);		
	mix_columns_inst2 : entity work.iMC
		port map(
			input  => input(95 downto 64),
			output => output(95 downto 64)
		);
	mix_columns_inst3 : entity work.iMC
		port map(
			input  => input(127 downto 96),
			output => output(127 downto 96)
		);	
end architecture rtl;