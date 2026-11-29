library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_mux_8x1_1bit is
-- تست‌بنچ پورت ندارد
end tb_mux_8x1_1bit;

architecture Behavioral of tb_mux_8x1_1bit is

    -- سیگنال‌های مشترک ورودی (مقداردهی اولیه شده)
    signal a0  : STD_LOGIC := '0';
    signal a1  : STD_LOGIC := '0';
    signal a2  : STD_LOGIC := '0';
    signal a3  : STD_LOGIC := '0';
    signal a4  : STD_LOGIC := '0';
    signal a5  : STD_LOGIC := '0';
    signal a6  : STD_LOGIC := '0';
    signal a7  : STD_LOGIC := '0';
    signal sel : STD_LOGIC_VECTOR(2 downto 0) := "000";

    -- دو خروجی مجزا جهت راستی‌آزمایی هر دو معماری
    signal y_by_2x1 : STD_LOGIC;
    signal y_by_4x1 : STD_LOGIC;

begin

    -- ۱. نمونه اول: ارجاع مستقیم و صریح به معماری Structural_by_2X1
    uut_2x1: entity work.mux_8x1_1bit(Structural_by_2X1)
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

    -- ۲. نمونه دوم: ارجاع مستقیم و صریح به معماری Structural_by_4X1
    uut_4x1: entity work.mux_8x1_1bit(Structural_by_4X1)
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

    -- پروسه اعمال ورودی‌ها
    process
    begin
        -- مقادیر نمونه ورودی
        a0 <= '1'; a1 <= '0'; a2 <= '1'; a3 <= '0';
        a4 <= '1'; a5 <= '1'; a6 <= '0'; a7 <= '1';

        -- پیمایش تمام حالات انتخابگر
        sel <= "000"; wait for 20 ns;
        sel <= "001"; wait for 20 ns;
        sel <= "010"; wait for 20 ns;
        sel <= "011"; wait for 20 ns;
        sel <= "100"; wait for 20 ns;
        sel <= "101"; wait for 20 ns;
        sel <= "110"; wait for 20 ns;
        sel <= "111"; wait for 20 ns;

        -- تست حالت دیگر
        a0 <= '0'; a1 <= '1'; a2 <= '0'; a3 <= '1';
        a4 <= '0'; a5 <= '0'; a6 <= '1'; a7 <= '0';

        sel <= "000"; wait for 20 ns;
        sel <= "011"; wait for 20 ns;
        sel <= "101"; wait for 20 ns;
        sel <= "111"; wait for 20 ns;

        wait;
    end process;

end Behavioral;