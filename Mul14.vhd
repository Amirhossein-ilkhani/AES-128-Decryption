library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity Mul14 is
    port (
        input  : in  STD_LOGIC_VECTOR(7 downto 0);
        output : out STD_LOGIC_VECTOR(7 downto 0)
    );
end Mul14;

architecture structural of Mul14 is

    component Mul8
        port (
            input  : in  STD_LOGIC_VECTOR(7 downto 0);
            output : out STD_LOGIC_VECTOR(7 downto 0)
        );
    end component;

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

    signal mul8_r : STD_LOGIC_VECTOR(7 downto 0);
    signal mul4_r : STD_LOGIC_VECTOR(7 downto 0);
    signal mul2_r : STD_LOGIC_VECTOR(7 downto 0);

begin
    
    Mul8_inst: Mul8 port map (
        input  => input,
        output => mul8_r
    );

    Mul4_inst: Mul4 port map (
        input  => input,
        output => mul4_r
    );

    Mul2_inst: Mul2 port map (
        input  => input,
        output => mul2_r
    );

    output <= mul8_r xor mul4_r xor mul2_r;

end structural;
