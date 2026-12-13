library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_dff_behavioral is
end tb_dff_behavioral;

architecture Behavioral of tb_dff_behavioral is
    signal clk : std_logic := '0';
    signal d   : std_logic := '0';
    signal q_pos_beh, qb_pos_beh : std_logic;
    signal q_neg_beh, qb_neg_beh : std_logic;
begin
    uut_pos_beh : entity work.dff(Behavioral_posedge)
        port map (clk => clk, d => d, q => q_pos_beh, q_bar => qb_pos_beh);

    uut_neg_beh : entity work.dff(Behavioral_negedge)
        port map (clk => clk, d => d, q => q_neg_beh, q_bar => qb_neg_beh);

    clk_process : process
    begin
        clk <= '0'; wait for 10 ns;
        clk <= '1'; wait for 10 ns;
    end process;

    stim_process : process
    begin
        d <= '0'; wait for 25 ns;
        d <= '1'; wait for 20 ns;
        d <= '0'; wait for 10 ns;
        d <= '1'; wait for 10 ns;
        d <= '0'; wait for 2 ns;
        d <= '1'; wait for 2 ns;
        d <= '0'; wait for 4 ns;
        d <= '1'; wait for 3 ns;
        d <= '0'; wait for 9 ns;
        d <= '1'; wait for 10 ns;
        d <= '0'; wait for 10 ns;
        d <= '1'; wait for 25 ns;
        wait;
    end process;
end Behavioral;
