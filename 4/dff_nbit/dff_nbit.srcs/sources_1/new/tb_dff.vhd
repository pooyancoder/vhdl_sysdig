library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_dff is
end tb_dff;

architecture Behavioral of tb_dff is

    -- ورودی‌های مشترک
    signal clk : std_logic := '0';
    signal d   : std_logic := '0';

    -- خروجی‌های جداگانه برای هر آرکیتکچر
    signal q_pos_nand, qb_pos_nand : std_logic;
    signal q_neg_nand, qb_neg_nand : std_logic;
    signal q_pos_and,  qb_pos_and  : std_logic;
    signal q_neg_and,  qb_neg_and  : std_logic;
    signal q_pos_beh,  qb_pos_beh  : std_logic;
    signal q_neg_beh,  qb_neg_beh  : std_logic;

begin

    -- ۱. نمونه‌سازی از هر ۶ آرکیتکچر به صورت همزمان
    uut_pos_nand : entity work.dff(Structural_posedge_nand_dlatch)
        port map (clk => clk, d => d, q => q_pos_nand, q_bar => qb_pos_nand);

    uut_neg_nand : entity work.dff(Structural_negedge_nand_dlatch)
        port map (clk => clk, d => d, q => q_neg_nand, q_bar => qb_neg_nand);

    uut_pos_and : entity work.dff(Structural_posedge_and_dlatch)
        port map (clk => clk, d => d, q => q_pos_and, q_bar => qb_pos_and);

    uut_neg_and : entity work.dff(Structural_negedge_and_dlatch)
        port map (clk => clk, d => d, q => q_neg_and, q_bar => qb_neg_and);

    uut_pos_beh : entity work.dff(Behavioral_posedge)
        port map (clk => clk, d => d, q => q_pos_beh, q_bar => qb_pos_beh);

    uut_neg_beh : entity work.dff(Behavioral_negedge)
        port map (clk => clk, d => d, q => q_neg_beh, q_bar => qb_neg_beh);

    -- ۲. پروسس تولید کلاک (دوره تناوب 20ns: هر 10ns تاگل می‌کند)
    clk_process : process
    begin
        clk <= '0';
        wait for 10 ns;
        clk <= '1';
        wait for 10 ns;
    end process;

    -- ۳. پروسس اعمال ورودی d در حالت‌های مختلف
    stim_process : process
    begin
        -- حالت ۱: مقدار اولیه 0 (یک سیکل کامل تا همه فلیپ‌فلاپ‌ها 0 بگیرند)
        d <= '0';
        wait for 25 ns;  -- لبه بالا در 10ns، لبه پایین در 20ns

        -- حالت ۲: تغییر d به 1 قبل از لبه بالا و نگه داشتن آن تا بعد از لبه پایین
        d <= '1';
        wait for 20 ns;  -- لبه بالا در 30ns و لبه پایین در 40ns (هر دو باید 1 شوند)

        -- حالت ۳: تغییر d به 0 فقط برای لبه بالا، و برگشت به 1 قبل از لبه پایین
        d <= '0';
        wait for 10 ns;  -- لبه بالا در 50ns (فقط posedgeها باید 0 شوند)
        d <= '1';
        wait for 10 ns;  -- لبه پایین در 60ns (negedgeها باید 1 بمانند)

        -- حالت ۴: تست گلیچ (تغییر سریع) در زمان clk=0 (نباید روی خروجی اثر بگذارد)
        d <= '0';
        wait for 2 ns;   -- t = 67ns
        d <= '1';
        wait for 2 ns;   -- t = 69ns
        d <= '0';
        wait for 4 ns;   -- لبه بالا در 70ns (باید 0 ثبت شود)

        -- حالت ۵: تست گلیچ در زمان clk=1 (مطمئن می‌شویم لچ نیست و لبه‌حساس است)
        d <= '1';
        wait for 3 ns;   -- t = 76ns
        d <= '0';
        wait for 9 ns;   -- لبه پایین در 80ns (negedgeها باید 0 شوند)

        -- حالت ۶: تغییر d به 1 برای لبه بالا و بلافاصله 0 برای لبه پایین
        d <= '1';
        wait for 10 ns;  -- لبه بالا در 90ns (posedgeها 1 می‌شوند)
        d <= '0';
        wait for 10 ns;  -- لبه پایین در 100ns (negedgeها 0 می‌شوند)

        -- حالت ۷: یک سیکل ثابت روی 1 برای تست نهایی
        d <= '1';
        wait for 25 ns;  -- لبه بالا در 110ns و لبه پایین در 120ns

        wait; -- توقف پروسس ورودی
    end process;

end Behavioral;