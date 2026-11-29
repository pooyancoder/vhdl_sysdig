----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 11/08/2026 05:49:07 PM
-- Design Name: 
-- Module Name: mux_2x1_1bit - Behavioral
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

entity mux_2x1_8bit is 
    port (
        s : in std_logic;
        a, b : in std_logic_vector (7 downto 0);
        y : out std_logic_vector (7 downto 0)
    );

end mux_2x1_8bit;


architecture behavieral of mux_2x1_8bit is

begin 

    process (s, a, b)
    begin
        if s = '0' then
            y <= a;
        elsif s = '1' then
            y <= b;
        else
            y <= "ZZZZZZZZ";   -- High-Impedance
        end if;
    end process;
        

end behavieral;
