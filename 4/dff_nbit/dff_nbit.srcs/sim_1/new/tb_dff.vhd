
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_dff is
end tb_dff;

architecture Behavioral of tb_dff is

    -- ورودی‌های مشترک
    signal clk : std_logic := '0';
    signal d   : std_logic := '0';

    -- خروجی‌های شش معماری
    signal q_pos_nand, qb_pos_nand : std_logic := '0';
    signal q_neg_nand, qb_neg_nand : std_logic := '0';

    signal q_pos_and, qb_pos_and : std_logic := '0';
    signal q_neg_and, qb_neg_and : std_logic := '0';

    signal q_pos_beh, qb_pos_beh : std_logic := '0';
    signal q_neg_beh, qb_neg_beh : std_logic := '0';

begin

    ------------------------------------------------
    -- 1. نمونه‌سازی شش معماری DFF
    ------------------------------------------------

    -- به دلیل باگ Vivado 2019.1 در نمونه‌سازی همزمان چند معماری از یک entity،
    -- هر بار فقط یکی از معماری‌ها را فعال بگذارید تا خروجی‌ها U نشوند.
    uut_pos_nand : entity work.dff(Structural_posedge_nand_dlatch)
        port map (
            clk   => clk,
            d     => d,
            q     => q_pos_nand,
            q_bar => qb_pos_nand
        );

--    uut_neg_nand : entity work.dff(Structural_negedge_nand_dlatch)
--        port map (
--            clk   => clk,
--            d     => d,
--            q     => q_neg_nand,
--            q_bar => qb_neg_nand
--        );

--    uut_pos_and : entity work.dff(Structural_posedge_and_dlatch)
--        port map (
--            clk   => clk,
--            d     => d,
--            q     => q_pos_and,
--            q_bar => qb_pos_and
--        );

--    uut_neg_and : entity work.dff(Structural_negedge_and_dlatch)
--        port map (
--            clk   => clk,
--            d     => d,
--            q     => q_neg_and,
--            q_bar => qb_neg_and
--        );

--    uut_pos_beh : entity work.dff(Behavioral_posedge)
--        port map (
--            clk   => clk,
--            d     => d,
--            q     => q_pos_beh,
--            q_bar => qb_pos_beh
--        );

--    uut_neg_beh : entity work.dff(Behavioral_negedge)
--        port map (
--            clk   => clk,
--            d     => d,
--            q     => q_neg_beh,
--            q_bar => qb_neg_beh
--        );


    ------------------------------------------------
    -- 2. تولید کلاک با دوره تناوب 20ns
    ------------------------------------------------

    clk_process : process
    begin
        loop
            clk <= '0';
            wait for 10 ns;

            clk <= '1';
            wait for 10 ns;
        end loop;
    end process;


    ------------------------------------------------
    -- 3. اعمال ورودی‌های تست
    ------------------------------------------------

    stim_process : process
    begin

        -- حالت 1: مقدار اولیه صفر
        d <= '0';
        wait for 25 ns;

        -- حالت 2: مقدار یک
        d <= '1';
        wait for 20 ns;

        -- حالت 3: تغییر صفر فقط برای لبه بالارونده
        d <= '0';
        wait for 10 ns;

        d <= '1';
        wait for 10 ns;

        -- حالت 4: تست گلیچ در clk = 0
        d <= '0';
        wait for 2 ns;

        d <= '1';
        wait for 2 ns;

        d <= '0';
        wait for 4 ns;

        -- حالت 5: تست گلیچ در clk = 1
        d <= '1';
        wait for 3 ns;

        d <= '0';
        wait for 9 ns;

        -- حالت 6: تغییر یک برای لبه بالا
        d <= '1';
        wait for 10 ns;

        -- تغییر صفر برای لبه پایین
        d <= '0';
        wait for 10 ns;

        -- حالت 7: مقدار یک برای تست نهایی
        d <= '1';
        wait for 25 ns;

        -- پایان اعمال ورودی
        wait;

    end process;

end Behavioral;
