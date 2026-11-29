----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 11/04/2026 09:33:45 AM
-- Design Name: 
-- Module Name: mux_2x1_8bit - Behavioral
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

entity mux_2x1_1bit is
    Port ( a0 : in STD_LOGIC;
           a1 : in STD_LOGIC;
           sel : in STD_LOGIC;
           y : out STD_LOGIC);
end mux_2x1_1bit;

architecture Behavioral of mux_2x1_1bit is
begin
    process(a0, a1, sel)
    begin
        if sel = '0' then
            y <= a0;
        elsif sel = '1' then    
            y <= a1;
        else
            y <= 'Z';
        end if;
    end process;
end Behavioral;
