----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 11/05/2026 09:30:31 AM
-- Design Name: 
-- Module Name: tb_mux_2x1_8bit - Behavioral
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

signal s : STD_LOGIC;
signal a, b : STD_LOGIC_VECTOR (7 downto 0);
signal y : STD_LOGIC_VECTOR (7 downto 0);

begin


    unit_under_test: entity work.mux_2x1_8bit
        port map (
            s => s,
            a => a,
            b => b,
            y => y
        );

    process
    begin
        -- Test case 1: s = '0', a = "00000000", b = "11111111"
        s <= '0';
        a <= "00000000";
        b <= "11111111";
        wait for 10 ns;

        -- Test case 2: s = '1', a = "00000000", b = "11111111"
        s <= '1';
        wait for 10 ns;

        -- Test case 3: s = '0', a = "10101010", b = "01010101"
        s <= '0';
        a <= "10101010";
        b <= "01010101";
        wait for 10 ns;

        -- Test case 4: s = '1', a = "10101010", b = "01010101"
        s <= '1';
        wait for 10 ns;

        -- Add more test cases as needed

        wait;
    end process;

end Behavioral;
