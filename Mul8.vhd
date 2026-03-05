library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity Mul8 is
    port (
        input  : in  STD_LOGIC_VECTOR(7 downto 0);
        output : out STD_LOGIC_VECTOR(7 downto 0)
    );
end Mul8;

architecture structural of Mul8 is

    component Mul4
        port (
            input  : in  STD_LOGIC_VECTOR(7 downto 0);
            output : out STD_LOGIC_VECTOR(7 downto 0)
        );
    end component;

    component Mul2
        port (
            input  : in  STD_LOGIC_VECTOR(7 downto 0);
            output : out STD_LOGIC_VECTOR(7 downto 0)
        );
    end component;

    signal intermediate : STD_LOGIC_VECTOR(7 downto 0);

begin

    Mul4_Inst: Mul4 port map (
        input  => input,
        output => intermediate
    );

    Mul2_Inst: Mul2 port map (
        input  => intermediate,
        output => output
    );

end structural;
