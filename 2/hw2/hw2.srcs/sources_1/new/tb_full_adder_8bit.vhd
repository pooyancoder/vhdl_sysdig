----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 11/08/2026 09:05:55 PM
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

    signal c_in, c_out : std_logic;
    signal a, b, sum : std_logic_vector (7 downto 0); 

begin


    unit_under_test : entity work.full_adder_8bit 
            port map (
                c_in => c_in,
                a => a,
                b => b,
                sum => sum,
                c_out => c_out
            );

    process
    begin 

        -- c_in = 0
        c_in <= '0'; a <= x"00"; b <= x"00"; wait for 10 ns;  -- sum=00, cout=0
        c_in <= '0'; a <= x"01"; b <= x"01"; wait for 10 ns;  -- sum=02, cout=0
        c_in <= '0'; a <= x"0F"; b <= x"01"; wait for 10 ns;  -- sum=10, cout=0
        c_in <= '0'; a <= x"7F"; b <= x"01"; wait for 10 ns;  -- sum=80, cout=0
        c_in <= '0'; a <= x"55"; b <= x"AA"; wait for 10 ns;  -- sum=FF, cout=0
        c_in <= '0'; a <= x"FF"; b <= x"01"; wait for 10 ns;  -- sum=00, cout=1
        c_in <= '0'; a <= x"FF"; b <= x"FF"; wait for 10 ns;  -- sum=FE, cout=1

        -- c_in = 1
        c_in <= '1'; a <= x"00"; b <= x"00"; wait for 10 ns;  -- sum=01, cout=0
        c_in <= '1'; a <= x"01"; b <= x"01"; wait for 10 ns;  -- sum=03, cout=0
        c_in <= '1'; a <= x"7F"; b <= x"00"; wait for 10 ns;  -- sum=80, cout=0
        c_in <= '1'; a <= x"55"; b <= x"AA"; wait for 10 ns;  -- sum=00, cout=1
        c_in <= '1'; a <= x"FF"; b <= x"00"; wait for 10 ns;  -- sum=00, cout=1
        c_in <= '1'; a <= x"FF"; b <= x"FF"; wait for 10 ns;  -- sum=FF, cout=1

        -- other patterns
        c_in <= '0'; a <= x"AA"; b <= x"AA"; wait for 10 ns;  -- sum=54, cout=1
        c_in <= '1'; a <= x"3C"; b <= x"C3"; wait for 10 ns;  -- sum=00, cout=1

        wait;


    end process;
    

end Behavioral;
