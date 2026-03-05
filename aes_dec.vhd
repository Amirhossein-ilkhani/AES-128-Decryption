library ieee;
use ieee.std_logic_1164.all;

entity aes_dec is
	port (
		clk 		: in  std_logic;
		rst 		: in  std_logic;
		dec_key 	: in  std_logic_vector(127 downto 0);
		ciphertext 	: in  std_logic_vector(127 downto 0);
		plaintext 	: out std_logic_vector(127 downto 0);
		done 		: out std_logic
	);
end aes_dec;

architecture rtl of aes_dec is

	signal mux_output 			: std_logic_vector(127 downto 0);
	signal reg_output 			: std_logic_vector(127 downto 0);
	signal inv_mixcol_input 	: std_logic_vector(127 downto 0);
	signal inv_mixcol_output 	: std_logic_vector(127 downto 0);
	signal invsr_input 			: std_logic_vector(127 downto 0);
	signal invsb_input 			: std_logic_vector(127 downto 0);
	signal feedback 			: std_logic_vector(127 downto 0);
	signal round_key 			: std_logic_vector(127 downto 0);
	signal round_const 			: std_logic_vector(  7 downto 0);
	signal is_first_round 		: std_logic;

begin
	
	mux_output <= ciphertext when rst = '1' else feedback;

	reg_inst : entity work.reg
		generic map(
			size => 128)
		port map(
			clk => clk,
			rst => rst,
			d   => mux_output,
			q   => reg_output);
	
	add_round_key_inst : entity work.add_round_key
		port map(
			input1 => reg_output,
			input2 => round_key,
			output => inv_mixcol_input);

	inv_mix_columns_inst : entity work.iMCs
		port map(
			input  => inv_mixcol_input,
			output => inv_mixcol_output);

	invsr_input <= inv_mixcol_input when is_first_round = '1' else inv_mixcol_output;

	inv_shift_rows_inst : entity work.iSR
		port map(
			input  => invsr_input,
			output => invsb_input);
	
	inv_sub_byte_inst : entity work.inv_sub_byte
		port map(
			input_data  => invsb_input,
			output_data => feedback);
			
	key_schedule_inst : entity work.key_schedule
	 	port map(
	 		clk         => clk,
	 		rst         => rst,
	 		key         => dec_key,
	 		round_const => round_const,
	 		round_key   => round_key);
			
	controller_inst : entity work.controller
	 	port map(
	 		clk            => clk,
	 		rst            => rst,
	 		RC             => round_const,
	 		FirstRound     => is_first_round,
	 		done           => done);

	 plaintext <= inv_mixcol_input;

end architecture rtl;
