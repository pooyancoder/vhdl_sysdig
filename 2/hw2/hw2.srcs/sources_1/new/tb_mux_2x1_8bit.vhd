----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 11/08/2026 06:03:25 PM
-- Design Name: 
-- Module Name: tb_mux_2x1_1bit - Behavioral
-- Project Name: 
-- Target Devices: 
-- Tool Versions: 
-- Description: 
-- 
-- Dependencies: 
-- 
-- Revision:
-- Revision 0.01 - File Created
-- Additional Comments:
-- 
----------------------------------------------------------------------------------


library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity tb_mux_2x1_8bit is
--  Port ( );
end tb_mux_2x1_8bit;

architecture Behavioral of tb_mux_2x1_8bit is

signal s : std_logic;
signal a, b, y : std_logic_vector (7 downto 0);

begin

    unit_under_test : entity work.mux_2x1_8bit
                    port map (
                        s => s,
                        a => a,
                        b => b,
                        y => y
                    );

    process
    begin

    s <= '0'; a <= x"00"; b <= x"FF"; wait for 10 ns;
    s <= '0'; a <= x"FF"; b <= x"00"; wait for 10 ns;
    s <= '0'; a <= x"AA"; b <= x"55"; wait for 10 ns;
    s <= '0'; a <= x"55"; b <= x"AA"; wait for 10 ns;
    s <= '0'; a <= x"3C"; b <= x"C3"; wait for 10 ns;

    -- ۲) s = '1' => انتظار: y = b
    s <= '1'; a <= x"00"; b <= x"FF"; wait for 10 ns;
    s <= '1'; a <= x"FF"; b <= x"00"; wait for 10 ns;
    s <= '1'; a <= x"AA"; b <= x"55"; wait for 10 ns;
    s <= '1'; a <= x"55"; b <= x"AA"; wait for 10 ns;
    s <= '1'; a <= x"3C"; b <= x"C3"; wait for 10 ns;

    -- ۳) تغییر s وقتی a و b ثابت‌اند (سوییچ بین ورودی‌ها)
    a <= x"12"; b <= x"34";
    s <= '0'; wait for 10 ns;
    s <= '1'; wait for 10 ns;
    s <= '0'; wait for 10 ns;

    -- ۴) تغییر a در حالی که s = '0' (b نباید روی y اثر بگذارد)
    s <= '0'; b <= x"FF";
    a <= x"01"; wait for 10 ns;
    a <= x"02"; wait for 10 ns;
    a <= x"04"; wait for 10 ns;
    a <= x"08"; wait for 10 ns;

    -- ۵) walking ones روی b با s = '1'
    s <= '1'; a <= x"00";
    b <= x"01"; wait for 10 ns;
    b <= x"02"; wait for 10 ns;
    b <= x"04"; wait for 10 ns;
    b <= x"08"; wait for 10 ns;
    b <= x"10"; wait for 10 ns;
    b <= x"20"; wait for 10 ns;
    b <= x"40"; wait for 10 ns;
    b <= x"80"; wait for 10 ns;

    -- ۶) شاخه else => انتظار: y = "ZZZZZZZZ"
    s <= 'Z'; a <= x"AA"; b <= x"55"; wait for 10 ns;
    s <= 'X'; a <= x"AA"; b <= x"55"; wait for 10 ns;

    wait;


    end process;
    


end Behavioral;
