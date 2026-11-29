----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 11/04/2026 10:10:10 AM
-- Design Name: 
-- Module Name: full_adder_8bit - Behavioral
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

entity full_adder_8bit is
    Port ( c_in : in STD_LOGIC;
           a : in STD_LOGIC_VECTOR (7 downto 0);
           b : in STD_LOGIC_VECTOR (7 downto 0);
           sum : out STD_LOGIC_VECTOR (7 downto 0);
           c_out : out STD_LOGIC);
end full_adder_8bit;

architecture structural of full_adder_8bit is

    component full_adder_1bit is 
        port( 
            A, B, Cin : in std_logic;
            Sum, Cout : out std_logic
        );
    end component;

    signal c01, c12, c23, c34, c45, c56, c67 : std_logic;
begin


full_adder0 : full_adder_1bit
                port map(a(0), b(0), c_in, sum(0), c01);

full_adder1 : full_adder_1bit
                port map(a(1), b(1), c01, sum(1), c12);

full_adder2 : full_adder_1bit
                port map(a(2), b(2), c12, sum(2), c23);

full_adder3 : full_adder_1bit
                port map(a(3), b(3), c23, sum(3), c34);

full_adder4 : full_adder_1bit
                port map(a(4), b(4), c34, sum(4), c45);

full_adder5 : full_adder_1bit
                port map(a(5), b(5), c45, sum(5), c56);

full_adder6 : full_adder_1bit
                port map(a(6), b(6), c56, sum(6), c67);

full_adder7 : full_adder_1bit
                port map(a(7), b(7), c67, sum(7), c_out);

end structural;
