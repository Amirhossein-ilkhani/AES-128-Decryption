library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_ARITH.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;

entity iMC is
    port (
        input    : in  STD_LOGIC_VECTOR(31 downto 0);
        output   : out STD_LOGIC_VECTOR(31 downto 0)
    );
end iMC;

architecture Behavioral of iMC is
    
    signal smul9, smul11, smul13, smul14    : STD_LOGIC_VECTOR(31 downto 0);
    signal sr0, sr1, sr2, sr3               : STD_LOGIC_VECTOR( 7 downto 0);
    
begin

    GenMul9: for i in 0 to 3 generate
        Mul9_inst: entity work.Mul9 port map(input((i * 8) + 7 downto i * 8), smul9((i * 8) + 7 downto i * 8));
    end generate;

    GenMul11: for i in 0 to 3 generate
        Mul11_inst: entity work.Mul11 port map(input((i * 8) + 7 downto i * 8), smul11((i * 8) + 7 downto i * 8));
    end generate;

    GenMul13: for i in 0 to 3 generate
        Mul13_inst: entity work.Mul13 port map(input((i * 8) + 7 downto i * 8), smul13((i * 8) + 7 downto i * 8));
    end generate;
    
    GenMul14: for i in 0 to 3 generate
        Mul14_inst: entity work.Mul14 port map(input((i * 8) + 7 downto i * 8), smul14((i * 8) + 7 downto i * 8));
    end generate;

    sr0 <= smul14(7 downto 0) xor smul11(15 downto 8) xor smul13(23 downto 16) xor smul9( 31 downto 24);
    sr1 <= smul9( 7 downto 0) xor smul14(15 downto 8) xor smul11(23 downto 16) xor smul13(31 downto 24);
    sr2 <= smul13(7 downto 0) xor smul9( 15 downto 8) xor smul14(23 downto 16) xor smul11(31 downto 24);
    sr3 <= smul11(7 downto 0) xor smul13(15 downto 8) xor smul9( 23 downto 16) xor smul14(31 downto 24);

    output <= sr3 & sr2 & sr1 & sr0;
end Behavioral;