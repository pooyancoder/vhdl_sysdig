----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 11/08/2026 05:06:07 PM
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

entity mux_2x1_1bit is
    Port ( s : in STD_LOGIC;
           a : in STD_LOGIC;
           b : in STD_LOGIC;
           y : out STD_LOGIC);
end mux_2x1_1bit;

architecture structural of mux_2x1_1bit is

signal s_not, x1, x2 : std_logic;

begin

    s_not <= not s;
    
    x1 <= s_not and a;
    x2 <= s and b;
    
    y <= x1 or x2;
    
end structural;
