library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity Mul4 is
    port (
        input  : in  STD_LOGIC_VECTOR(7 downto 0);
        output : out STD_LOGIC_VECTOR(7 downto 0)
    );
end Mul4;

architecture structural of Mul4 is

    component Mul2
        port (
            input  : in  STD_LOGIC_VECTOR(7 downto 0);
            output : out STD_LOGIC_VECTOR(7 downto 0)
        );
    end component;

    signal intermediate : STD_LOGIC_VECTOR(7 downto 0);

begin

    Mul2_Inst1: Mul2 port map (
        input  => input,
        output => intermediate
    );

    Mul2_Inst2: Mul2 port map (
        input  => intermediate,
        output => output
    );

end structural;
