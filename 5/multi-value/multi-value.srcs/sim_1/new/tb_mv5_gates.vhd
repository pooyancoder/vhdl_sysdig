use work.mv5_pkg.all;

entity tb_mv5_gates is
end tb_mv5_gates;

architecture Behavioral of tb_mv5_gates is

    signal a      : mv5 := '0';
    signal b      : mv5 := '0';
    signal y_not  : mv5;
    signal y_and  : mv5;
    signal y_or   : mv5;
    signal y_nand : mv5;
    signal y_nor  : mv5;
    signal y_xor  : mv5;

begin

    uut : entity work.mv5_gates_top(structural)
        port map (
            a      => a,
            b      => b,
            y_not  => y_not,
            y_and  => y_and,
            y_or   => y_or,
            y_nand => y_nand,
            y_nor  => y_nor,
            y_xor  => y_xor
        );

    stim_proc : process
    begin
        -- All 25 combinations of ('U', 'X', '0', '1', 'Z')
        for va in mv5 loop
            for vb in mv5 loop
                a <= va;
                b <= vb;
                wait for 10 ns;
            end loop;
        end loop;

        wait;
    end process;

end Behavioral;
