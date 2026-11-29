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
    port ( s : in std_logic;
           a : in std_logic;
           b : in std_logic;
           y : out std_logic);
end mux_2x1_1bit;

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity mux_2x1_8bit is
    Port ( s : in STD_LOGIC;
           a : in STD_LOGIC_VECTOR (7 downto 0);
           b : in STD_LOGIC_VECTOR (7 downto 0);
           y : out STD_LOGIC_VECTOR (7 downto 0));
end mux_2x1_8bit;

architecture dataflow of mux_2x1_1bit is

signal n_s, a_and_ns, b_and_s : std_logic;

begin

n_s <= not s;
a_and_ns <= n_s and a;
b_and_s <= s and b;
y <= a_and_ns or b_and_s;


end dataflow;

architecture structural of mux_2x1_8bit is

    component mux_2x1_1bit is 
        port( s : in std_logic;
              a : in std_logic;
              b : in std_logic;
              y : out std_logic);
    end component;
 
    begin

    mux0 : mux_2x1_1bit 
        port map(s, a(0), b(0), y(0));

    mux1 : mux_2x1_1bit 
        port map(s, a(1), b(1), y(1));
    
    mux2 : mux_2x1_1bit 
        port map(s, a(2), b(2), y(2));
    
    mux3 : mux_2x1_1bit 
        port map(s, a(3), b(3), y(3));

    mux4 : mux_2x1_1bit 
        port map(s, a(4), b(4), y(4));
    
    mux5 : mux_2x1_1bit 
        port map(s, a(5), b(5), y(5));
    
    mux6 : mux_2x1_1bit 
        port map(s, a(6), b(6), y(6));

    mux7 : mux_2x1_1bit 
        port map(s, a(7), b(7), y(7));


end structural;
