library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity iSR is
    Port ( 
		input  : in  STD_LOGIC_VECTOR(127 downto 0);
		output : out STD_LOGIC_VECTOR(127 downto 0));
end iSR;

architecture Behavioral of iSR is

	-- type MyArray is array (0 to 15) of integer;
	-- constant table : MyArray := (0, 5, 10, 15, 4, 9, 14, 3, 8, 13, 2, 7, 12, 1, 6, 11);

begin

	-- Gen: for i in 0 to 15 generate
	-- 	output((15-i)*8+7 downto (15-i)*8) <= input((15-table(i))*8+7 downto (15-table(i))*8);
	-- end generate;		

	output(127 downto  120) <= input(31  downto 24);
	output(119 downto  112) <= input(55  downto 48);
	output(111 downto  104) <= input(79  downto 72);
	output(103 downto  96) 	<= input(103 downto 96);
	output(95  downto  88) 	<= input(127 downto 120);
	output(87  downto  80) 	<= input(23  downto 16);
	output(79  downto  72) 	<= input(47  downto 40);
	output(71  downto  64) 	<= input(71  downto 64);
	output(63  downto  56) 	<= input(95  downto 88);
	output(55  downto  48) 	<= input(119 downto 112);
	output(47  downto  40) 	<= input(15  downto 8);
	output(39  downto  32) 	<= input(39  downto 32);
	output(31  downto  24) 	<= input(63  downto 56);
	output(23  downto  16) 	<= input(87  downto 80);
	output(15  downto  8) 	<= input(111 downto 104);
	output(7   downto  0) 	<= input(7   downto 0);	

end Behavioral;

