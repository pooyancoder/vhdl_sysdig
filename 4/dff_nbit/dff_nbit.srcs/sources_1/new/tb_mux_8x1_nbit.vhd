library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_mux_8x1_nbit is
end tb_mux_8x1_nbit;

architecture Behavioral of tb_mux_8x1_nbit is

    constant N : integer := 8;

    signal a0, a1, a2, a3, a4, a5, a6, a7 : std_logic_vector(N-1 downto 0);
    signal sel : std_logic_vector(2 downto 0) := "000";
    signal y   : std_logic_vector(N-1 downto 0);

begin

    uut : entity work.mux_8x1_nbit(structural)
        generic map (n => N)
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
            y   => y
        );

    stim_process : process
    begin
        -- مقادیر متمایز و مشخص برای هر ورودی تا در خروجی راحت تشخیص داده شوند
        a0 <= x"00";
        a1 <= x"11";
        a2 <= x"22";
        a3 <= x"33";
        a4 <= x"44";
        a5 <= x"55";
        a6 <= x"66";
        a7 <= x"77";

        -- تست هر ۸ حالت سلکتور
        sel <= "000"; wait for 10 ns; -- y باید x"00" شود
        sel <= "001"; wait for 10 ns; -- y باید x"11" شود
        sel <= "010"; wait for 10 ns; -- y باید x"22" شود
        sel <= "011"; wait for 10 ns; -- y باید x"33" شود
        sel <= "100"; wait for 10 ns; -- y باید x"44" شود
        sel <= "101"; wait for 10 ns; -- y باید x"55" شود
        sel <= "110"; wait for 10 ns; -- y باید x"66" شود
        sel <= "111"; wait for 10 ns; -- y باید x"77" شود

        -- تست تغییر ورودی انتخاب‌شده در حالی که sel ثابت است (sel = "111")
        a7 <= x"AA";
        wait for 10 ns; -- y باید بلافاصله x"AA" شود

        -- تست تغییر ورودی غیرانتخاب‌شده (نباید روی y اثر بگذارد)
        a0 <= x"FF";
        wait for 10 ns; -- y باید همچنان x"AA" بماند

        -- برگشت به a0 برای اطمینان از مقدار جدیدش
        sel <= "000";
        wait for 10 ns; -- y باید x"FF" شود

        wait;
    end process;

end Behavioral;