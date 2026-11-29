library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_mux_8x1_8bit is
-- تست‌بنچ پورت ندارد
end tb_mux_8x1_8bit;

architecture Behavioral of tb_mux_8x1_8bit is

    -- ورودی‌های مشترک
    signal a0  : STD_LOGIC_VECTOR(7 downto 0) := (others => '0');
    signal a1  : STD_LOGIC_VECTOR(7 downto 0) := (others => '0');
    signal a2  : STD_LOGIC_VECTOR(7 downto 0) := (others => '0');
    signal a3  : STD_LOGIC_VECTOR(7 downto 0) := (others => '0');
    signal a4  : STD_LOGIC_VECTOR(7 downto 0) := (others => '0');
    signal a5  : STD_LOGIC_VECTOR(7 downto 0) := (others => '0');
    signal a6  : STD_LOGIC_VECTOR(7 downto 0) := (others => '0');
    signal a7  : STD_LOGIC_VECTOR(7 downto 0) := (others => '0');
    signal sel : STD_LOGIC_VECTOR(2 downto 0) := "000";

    -- دو خروجی مجزا جهت تست هر دو معماری
    signal y_by_4x1 : STD_LOGIC_VECTOR(7 downto 0);
    signal y_by_2x1 : STD_LOGIC_VECTOR(7 downto 0);

begin

    -- ۱. نمونه اول: ارجاع مستقیم به معماری structural_by_4x1
    uut_4x1: entity work.mux_8x1_8bit(structural_by_4x1)
        port map (
            a0  => a0,
            a1  => a1,
            a2  => a2,
            a3  => a3,
            a4  => a4,
            a5  => a5,
            a6  => a6,
            a7  => a7,
            sel => sel,
            y   => y_by_4x1
        );

    -- ۲. نمونه دوم: ارجاع مستقیم به معماری structural_by_2x1
    uut_2x1: entity work.mux_8x1_8bit(structural_by_2x1)
        port map (
            a0  => a0,
            a1  => a1,
            a2  => a2,
            a3  => a3,
            a4  => a4,
            a5  => a5,
            a6  => a6,
            a7  => a7,
            sel => sel,
            y   => y_by_2x1
        );

    -- اعمال ورودی‌ها
    process
    begin
        -- مقداردهی ورودی‌ها با داده‌های مشخص هگزادسیمال
        a0 <= x"11";
        a1 <= x"22";
        a2 <= x"33";
        a3 <= x"44";
        a4 <= x"55";
        a5 <= x"66";
        a6 <= x"77";
        a7 <= x"88";

        -- پیمایش تمام حالات انتخابگر
        sel <= "000"; wait for 20 ns;
        sel <= "001"; wait for 20 ns;
        sel <= "010"; wait for 20 ns;
        sel <= "011"; wait for 20 ns;
        sel <= "100"; wait for 20 ns;
        sel <= "101"; wait for 20 ns;
        sel <= "110"; wait for 20 ns;
        sel <= "111"; wait for 20 ns;

        -- تست تغییر ورودی
        a3  <= x"EE";
        sel <= "011"; wait for 20 ns;

        wait;
    end process;

end Behavioral;