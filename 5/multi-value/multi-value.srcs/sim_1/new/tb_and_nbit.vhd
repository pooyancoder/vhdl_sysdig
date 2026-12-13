library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_and_nbit is
end tb_and_nbit;

architecture Behavioral of tb_and_nbit is

    constant N : integer := 4;

    signal a : std_logic_vector(N - 1 downto 0) := (others => '0');
    signal b : std_logic_vector(N - 1 downto 0) := (others => '0');
    signal y : std_logic_vector(N - 1 downto 0);

begin

    uut : entity work.and_nbit(structural)
        generic map (n => N)
        port map (
            a => a,
            b => b,
            y => y
        );

    stim_proc : process
    begin
        a <= "0000"; b <= "0000"; wait for 20 ns;
        a <= "1010"; b <= "1100"; wait for 20 ns; -- y = "1000"
        a <= "1111"; b <= "0101"; wait for 20 ns; -- y = "0101"
        a <= "1111"; b <= "1111"; wait for 20 ns; -- y = "1111"
        a <= "0110"; b <= "1001"; wait for 20 ns; -- y = "0000"
        wait;
    end process;

end Behavioral;
