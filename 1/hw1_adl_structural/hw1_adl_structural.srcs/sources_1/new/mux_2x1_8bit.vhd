----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 11/05/2026 01:23:35 AM
-- Design Name: 
-- Module Name: mux_2x1_8bit - structural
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
    Port ( s : in STD_LOGIC;
           a : in STD_LOGIC_VECTOR (7 downto 0);
           b : in STD_LOGIC_VECTOR (7 downto 0);
           y : out STD_LOGIC_VECTOR (7 downto 0));
end mux_2x1_8bit;

architecture structural of mux_2x1_8bit is

signal s_not : STD_LOGIC;
signal x1, x2 : STD_LOGIC_VECTOR (7 downto 0);

begin

    s_not <= not s;

    x1 <= a and (7 downto 0 => s_not);
    x2 <= b and (7 downto 0 => s);

    y <= x1 or x2;

end structural;