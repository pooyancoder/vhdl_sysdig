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

entity tb_mux_2x1_1bit is
--  Port ( );
end tb_mux_2x1_1bit;

architecture Behavioral of tb_mux_2x1_1bit is

signal s, a, b, y : std_logic;

begin

    unit_under_test : entity work.mux_2x1_1bit
                    port map (
                        s => s,
                        a => a,
                        b => b,
                        y => y
                    );

    process
    begin

        -- s a b
    s <= '0'; a <= '0'; b <= '0'; wait for 10 ns;
    s <= '0'; a <= '0'; b <= '1'; wait for 10 ns;
    s <= '0'; a <= '1'; b <= '0'; wait for 10 ns;
    s <= '0'; a <= '1'; b <= '1'; wait for 10 ns;
    s <= '1'; a <= '0'; b <= '0'; wait for 10 ns;
    s <= '1'; a <= '0'; b <= '1'; wait for 10 ns;
    s <= '1'; a <= '1'; b <= '0'; wait for 10 ns;
    s <= '1'; a <= '1'; b <= '1'; wait for 10 ns;
    wait;


    end process;
    


end Behavioral;
