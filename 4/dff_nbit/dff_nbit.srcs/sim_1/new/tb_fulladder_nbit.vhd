library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_full_adder_nbit is
end tb_full_adder_nbit;

architecture Behavioral of tb_full_adder_nbit is

    constant N : integer := 8;

    signal a    : std_logic_vector(N-1 downto 0) := (others => '0');
    signal b    : std_logic_vector(N-1 downto 0) := (others => '0');
    signal cin  : std_logic := '0';
    signal sum  : std_logic_vector(N-1 downto 0);
    signal cout : std_logic;

begin

    uut : entity work.full_adder_nbit(structural)
        generic map (n => N)
        port map (
            a    => a,
            b    => b,
            cin  => cin,
            sum  => sum,
            cout => cout
        );

    stim_process : process
    begin
        -- 1. 0 + 0 + 0 = 0, cout = 0
        a <= x"00"; b <= x"00"; cin <= '0';
        wait for 10 ns;

        -- 2. 0 + 0 + 1 = 1, cout = 0
        a <= x"00"; b <= x"00"; cin <= '1';
        wait for 10 ns;

        -- 3. 15 + 10 + 0 = 25 (x"19"), cout = 0
        a <= x"0F"; b <= x"0A"; cin <= '0';
        wait for 10 ns;

        -- 4. 15 + 10 + 1 = 26 (x"1A"), cout = 0
        a <= x"0F"; b <= x"0A"; cin <= '1';
        wait for 10 ns;

        -- 5. تست بیت‌های یکی‌درمیان بدون سرریز: x"AA" + x"55" + 0 = x"FF", cout = 0
        a <= x"AA"; b <= x"55"; cin <= '0';
        wait for 10 ns;

        -- 6. تست انتشار کری در کل ۸ بیت: x"AA" + x"55" + 1 = x"00", cout = 1
        a <= x"AA"; b <= x"55"; cin <= '1';
        wait for 10 ns;

        -- 7. تست سرریز با 1: x"FF" + x"01" + 0 = x"00", cout = 1
        a <= x"FF"; b <= x"01"; cin <= '0';
        wait for 10 ns;

        -- 8. ماکزیمم مقدار بدون cin: x"FF" + x"FF" + 0 = x"FE", cout = 1
        a <= x"FF"; b <= x"FF"; cin <= '0';
        wait for 10 ns;

        -- 9. ماکزیمم مقدار با cin: x"FF" + x"FF" + 1 = x"FF", cout = 1
        a <= x"FF"; b <= x"FF"; cin <= '1';
        wait for 10 ns;

        wait;
    end process;

end Behavioral;