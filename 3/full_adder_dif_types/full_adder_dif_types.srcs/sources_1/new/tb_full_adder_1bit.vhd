----------------------------------------------------------------------------------
-- Module Name: tb_full_adder_1bit - Behavioral
-- Description: Simple testbench. All 7 architectures of full_adder_1bit are
--              instantiated side by side and share the same inputs.
--              Each one has its own sum/cout signals for the waveform.
----------------------------------------------------------------------------------

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_full_adder_1bit is
end tb_full_adder_1bit;

architecture sim of tb_full_adder_1bit is

    -- shared inputs
    signal a, b, cin : std_logic := '0';

    -- outputs, one pair per architecture
    signal sum_dataflow,   cout_dataflow   : std_logic;
    signal sum_structural, cout_structural : std_logic;
    signal sum_numeric,    cout_numeric    : std_logic;
    signal sum_if,         cout_if         : std_logic;
    signal sum_case,       cout_case       : std_logic;
    signal sum_when_else,  cout_when_else  : std_logic;
    signal sum_with_select, cout_with_select : std_logic;

begin

    uut_dataflow : entity work.full_adder_1bit(dataflow)
        port map (cin => cin, a => a, b => b,
                  cout => cout_dataflow, sum => sum_dataflow);

    uut_structural : entity work.full_adder_1bit(structural)
        port map (cin => cin, a => a, b => b,
                  cout => cout_structural, sum => sum_structural);

    uut_numeric : entity work.full_adder_1bit(numeric_behavieral)
        port map (cin => cin, a => a, b => b,
                  cout => cout_numeric, sum => sum_numeric);

    uut_if : entity work.full_adder_1bit(if_behavioral)
        port map (cin => cin, a => a, b => b,
                  cout => cout_if, sum => sum_if);

    uut_case : entity work.full_adder_1bit(case_behavieral)
        port map (cin => cin, a => a, b => b,
                  cout => cout_case, sum => sum_case);

    uut_when_else : entity work.full_adder_1bit(when_else)
        port map (cin => cin, a => a, b => b,
                  cout => cout_when_else, sum => sum_when_else);

    uut_with_select : entity work.full_adder_1bit(with_select)
        port map (cin => cin, a => a, b => b,
                  cout => cout_with_select, sum => sum_with_select);

    -- stimulus: all 8 combinations of a, b, cin
    process
    begin
        a <= '0'; b <= '0'; cin <= '0'; wait for 10 ns;
        a <= '0'; b <= '0'; cin <= '1'; wait for 10 ns;
        a <= '0'; b <= '1'; cin <= '0'; wait for 10 ns;
        a <= '0'; b <= '1'; cin <= '1'; wait for 10 ns;
        a <= '1'; b <= '0'; cin <= '0'; wait for 10 ns;
        a <= '1'; b <= '0'; cin <= '1'; wait for 10 ns;
        a <= '1'; b <= '1'; cin <= '0'; wait for 10 ns;
        a <= '1'; b <= '1'; cin <= '1'; wait for 10 ns;
        wait;
    end process;

end sim;