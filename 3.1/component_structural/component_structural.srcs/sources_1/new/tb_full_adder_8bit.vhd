library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_full_adder_8bit is
-- تست‌بنچ‌ها پورتی ندارند
end tb_full_adder_8bit;

architecture Behavioral of tb_full_adder_8bit is

    -- ۱. معرفی کامپوننت ماژول اصلی
    component full_adder_8bit
        Port ( c_in  : in STD_LOGIC;
               a     : in STD_LOGIC_VECTOR (7 downto 0);
               b     : in STD_LOGIC_VECTOR (7 downto 0);
               sum   : out STD_LOGIC_VECTOR (7 downto 0);
               c_out : out STD_LOGIC);
    end component;

    -- ۲. تعریف سیگنال‌های داخلی برای اتصال به ماژول
    signal c_in  : STD_LOGIC := '0';
    signal a     : STD_LOGIC_VECTOR(7 downto 0) := (others => '0');
    signal b     : STD_LOGIC_VECTOR(7 downto 0) := (others => '0');
    signal sum   : STD_LOGIC_VECTOR(7 downto 0);
    signal c_out : STD_LOGIC;

begin

    -- ۳. نمونه‌سازی ماژول مورد آزمایش (UUT)
    uut: full_adder_8bit
        port map (
            c_in  => c_in,
            a     => a,
            b     => b,
            sum   => sum,
            c_out => c_out
        );

    -- ۴. پروسه اعمال مقادیر آزمایشی (Stimulus Process)
    stim_proc: process
    begin
        -- حالت ۱: جمع دو صفر (0 + 0 + 0 = 0)
        a    <= "00000000";
        b    <= "00000000";
        c_in <= '0';
        wait for 20 ns;

        -- حالت ۲: جمع دو عدد ساده بدون کری (5 + 10 = 15)
        a    <= "00000101"; -- 5
        b    <= "00001010"; -- 10
        c_in <= '0';
        wait for 20 ns;

        -- حالت ۳: همان جمع با ورودی کری فعال (5 + 10 + 1 = 16)
        c_in <= '1';
        wait for 20 ns;

        -- حالت ۴: تست رانش کری متوالی (01010101 + 10101010 = 11111111)
        a    <= "01010101"; -- 85
        b    <= "10101010"; -- 170
        c_in <= '0';
        wait for 20 ns;

        -- حالت ۵: تولید سرریز Carry-out نهایی (255 + 1 = 0 با Cout = 1)
        a    <= "11111111"; -- 255
        b    <= "00000001"; -- 1
        c_in <= '0';
        wait for 20 ns;

        -- حالت ۶: ماکزیمم مقادیر ممکن (255 + 255 + 1 = 255 با Cout = 1)
        a    <= "11111111";
        b    <= "11111111";
        c_in <= '1';
        wait for 20 ns;

        -- پایان شبیه‌سازی
        wait;
    end process;

end Behavioral;