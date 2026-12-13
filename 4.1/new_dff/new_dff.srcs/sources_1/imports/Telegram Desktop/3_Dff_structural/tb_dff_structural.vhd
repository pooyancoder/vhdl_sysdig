library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_dff_structural is
end tb_dff_structural;

architecture Behavioral of tb_dff_structural is
    signal clk : std_logic := '0';
    signal d   : std_logic := '0';
    signal q_pos_nand, qb_pos_nand : std_logic;
    signal q_neg_nand, qb_neg_nand : std_logic;
    signal q_pos_and,  qb_pos_and  : std_logic;
    signal q_neg_and,  qb_neg_and  : std_logic;
begin
    uut_pos_nand : entity work.dff(Structural_posedge_nand_dlatch)
        port map (clk => clk, d => d, q => q_pos_nand, q_bar => qb_pos_nand);

    uut_neg_nand : entity work.dff(Structural_negedge_nand_dlatch)
        port map (clk => clk, d => d, q => q_neg_nand, q_bar => qb_neg_nand);

    uut_pos_and : entity work.dff(Structural_posedge_and_dlatch)
        port map (clk => clk, d => d, q => q_pos_and, q_bar => qb_pos_and);

    uut_neg_and : entity work.dff(Structural_negedge_and_dlatch)
        port map (clk => clk, d => d, q => q_neg_and, q_bar => qb_neg_and);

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
