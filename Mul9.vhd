library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity Mul9 is
    port (
        input  : in  STD_LOGIC_VECTOR(7 downto 0);
        output : out STD_LOGIC_VECTOR(7 downto 0)
    );
end Mul9;

architecture structural of Mul9 is

    component Mul8
        port (
            input  : in  STD_LOGIC_VECTOR(7 downto 0);
            output : out STD_LOGIC_VECTOR(7 downto 0)
        );
    end component;

    signal intermediate : STD_LOGIC_VECTOR(7 downto 0);

begin
    
    Mul8_Inst: Mul8 port map (
        input  => input,
        output => intermediate
    );

    output <= intermediate xor input;

end structural;
