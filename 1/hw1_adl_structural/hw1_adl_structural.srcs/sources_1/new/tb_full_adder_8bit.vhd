----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 11/05/2026 09:45:30 AM
-- Design Name: 
-- Module Name: tb_full_adder_8bit - Behavioral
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

entity tb_full_adder_8bit is
--  Port ( );
end tb_full_adder_8bit;

architecture Behavioral of tb_full_adder_8bit is

signal c_in : STD_LOGIC;
signal a, b : std_logic_vector (7 downto 0);
signal sum : std_logic_vector (7 downto 0);
signal c_out : STD_LOGIC;

begin

unit_under_test: entity work.full_adder_8bit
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
        a <= "00000000";
        b <= "00000001";
        
        wait for 5 ns;

        c_in <= '1';
        a <= "00000001";
        b <= "00000011";

        wait for 5 ns;

        c_in <= '1';
        a <= "10101011";
        b <= "01010100";

        wait for 5 ns;

        c_in <= '1';
        a <= "11111111";
        b <= "11111111";

        wait for 5 ns;  

        wait;
    end process;

end Behavioral;
