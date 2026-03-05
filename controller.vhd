library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity Controller is
	port (
		clk 		: in  STD_LOGIC;
		rst 		: in  STD_LOGIC;
		RC  		: out STD_LOGIC_VECTOR(7 downto 0);
		FirstRound 	: out STD_LOGIC;
		done 		: out STD_LOGIC);
end Controller;

architecture Behavioral of Controller is

	-- constant rcon_table 	: STD_LOGIC_VECTOR(87 downto 0) := x"361b804020100804020100";	
	constant rcon_table 	: STD_LOGIC_VECTOR(87 downto 0) := x"0001020408102040801b36";
	signal round_constant 	: STD_LOGIC_VECTOR( 7 downto 0);

begin
	counter : process(clk) is
		variable i : integer range 0 to (2**4) - 1 := 0;
	begin
		if rising_edge(clk) then 
			if (rst = '1') then
				i := 0;
			else
				i := i + 1;
			end if;
		end if;

		round_constant <= rcon_table((i + 1)*8  - 1 downto 8*i);
	end process counter;

	RC 			<= round_constant;
	-- done 		<= '1' when round_constant = x"36" else '0';
	done 		<= '1' when round_constant = x"00" else '0';
	-- FirstRound 	<= '1' when round_constant = x"00" else '0';
	FirstRound 	<= '1' when round_constant = x"36" else '0';
end architecture Behavioral;
