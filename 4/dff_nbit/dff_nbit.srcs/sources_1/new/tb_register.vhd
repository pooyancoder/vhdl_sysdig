library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_reg_nbit is
end tb_reg_nbit;

architecture Behavioral of tb_reg_nbit is

    constant N : integer := 8;

    -- ورودی‌های مشترک
    signal clk : std_logic := '0';
    signal rst : std_logic := '0';
    signal oe  : std_logic := '1';
    signal d   : std_logic_vector(N-1 downto 0) := (others => '0');

    -- خروجی‌های جداگانه برای هر ۴ آرکیتکچر
    signal q_beh_async : std_logic_vector(N-1 downto 0);
    signal q_beh_sync  : std_logic_vector(N-1 downto 0);
    signal q_str_async : std_logic_vector(N-1 downto 0);
    signal q_str_sync  : std_logic_vector(N-1 downto 0);

begin

    -- نمونه‌سازی همزمان از هر ۴ آرکیتکچر
    uut_beh_async : entity work.reg_nbit(Behavioral_async)
        generic map (n => N)
        port map (clk => clk, rst => rst, oe => oe, d => d, q => q_beh_async);

    uut_beh_sync : entity work.reg_nbit(Behavioral_sync)
        generic map (n => N)
        port map (clk => clk, rst => rst, oe => oe, d => d, q => q_beh_sync);

    uut_str_async : entity work.reg_nbit(Structural_async)
        generic map (n => N)
        port map (clk => clk, rst => rst, oe => oe, d => d, q => q_str_async);

    uut_str_sync : entity work.reg_nbit(Structural_sync)
        generic map (n => N)
        port map (clk => clk, rst => rst, oe => oe, d => d, q => q_str_sync);

    -- پروسس تولید کلاک (دوره تناوب 20ns)
    clk_process : process
    begin
        clk <= '0';
        wait for 10 ns;
        clk <= '1';
        wait for 10 ns;
    end process;

    -- پروسس اعمال ورودی‌ها
    stim_process : process
    begin
        -- 1. ریست اولیه
        rst <= '1'; oe <= '1'; d <= x"AA";
        wait for 25 ns; -- لبه بالا در 10ns (همه 00 می‌شوند)

        -- 2. بارگذاری داده عادی
        rst <= '0'; d <= x"55";
        wait for 20 ns; -- لبه بالا در 30ns (همه 55 می‌شوند)

        -- 3. تست تفاوت ریست Async و Sync بین دو لبه کلاک (در t=45ns)
        rst <= '1'; d <= x"FF";
        wait for 10 ns; -- در 45ns فقط asyncها فوری 00 می‌شوند؛ در لبه 50ns syncها هم 00 می‌شوند

        -- 4. برداشتن ریست و بارگذاری داده جدید
        rst <= '0'; d <= x"A5";
        wait for 20 ns; -- لبه بالا در 70ns (همه A5 می‌شوند)

        -- 5. تست خروجی سه‌حالته (Z) و نمونه‌برداری داخلی در زمان oe = 0
        oe <= '0'; d <= x"3C";
        wait for 20 ns; -- خروجی‌ها Z می‌شوند ولی در لبه 90ns مقدار 3C داخل رجیستر ثبت می‌شود

        -- 6. فعال کردن دوباره oe (باید بلافاصله 3C دیده شود)
        oe <= '1';
        wait for 15 ns;

        wait;
    end process;

end Behavioral;