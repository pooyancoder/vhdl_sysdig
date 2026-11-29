----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 11/05/2026 09:38:57 AM
-- Design Name: 
-- Module Name: tb_full_adder_1bit - Behavioral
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

entity tb_full_adder_1bit is
--  Port ( );
end tb_full_adder_1bit;

architecture Behavioral of tb_full_adder_1bit is

signal c_in : STD_LOGIC;
signal a, b : STD_LOGIC;
signal sum, c_out : STD_LOGIC;

begin

    unit_under_test: entity work.full_adder_1bit
    port map (
        c_in => c_in,
        a => a,
        b => b,
        sum => sum,
        c_out => c_out
    );

    process
    begin

        c_in <= '0';
        a <= '0';
        b <= '1';

        wait for 5 ns;

        c_in <= '1';
        a <= '1';

        wait for 5 ns;


        c_in <= '1';
        a <= '0';
        b <= '1';

        wait for 5 ns;

        b <= '1';

        wait for 5 ns;

        wait;

    end process;

end Behavioral;
