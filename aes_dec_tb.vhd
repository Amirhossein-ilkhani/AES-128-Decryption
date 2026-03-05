library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_ARITH.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;

entity aes_dec_tb is
end aes_dec_tb;

architecture Behavioral of aes_dec_tb is
    component aes_dec
        port (
            clk         : in  std_logic;
            rst         : in  std_logic;
            dec_key     : in  std_logic_vector(127 downto 0);
            ciphertext  : in  std_logic_vector(127 downto 0);
            plaintext   : out std_logic_vector(127 downto 0);
            done        : out std_logic
        );
    end component;

    signal clk_tb       : std_logic := '0';
    signal rst_tb       : std_logic := '0';
    signal dec_key_tb   : std_logic_vector(127 downto 0) := (others => '0');
    signal ciphertext_tb: std_logic_vector(127 downto 0) := (others => '0');
    signal plaintext_tb : std_logic_vector(127 downto 0);
    signal done_tb      : std_logic;

    constant CLK_PERIOD : time := 10 ns;
begin
    uut: aes_dec 
        port map (
            clk        => clk_tb,
            rst        => rst_tb,
            dec_key    => dec_key_tb,
            ciphertext => ciphertext_tb,
            plaintext  => plaintext_tb,
            done       => done_tb
        );

    clk_process: process
    begin
        while true loop
            clk_tb <= not clk_tb;
            wait for CLK_PERIOD / 2;
        end loop;
    end process;

    stim_proc: process
    begin
        -- Reset
        rst_tb <= '1';
        ciphertext_tb <= X"5ac5b47080b7cdd830047b6ad8e0c469";
        dec_key_tb    <= X"c5302b4d8ba707f3174a94e37f1d1113";
        wait for 35 ns;
        rst_tb <= '0';

        wait for 100 ns;  -- Wait for decryption

        wait;
    end process;
end Behavioral;