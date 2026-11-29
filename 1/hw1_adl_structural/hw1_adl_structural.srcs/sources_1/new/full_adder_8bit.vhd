----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 11/05/2026 01:38:47 AM
-- Design Name: 
-- Module Name: full_adder_8bit - structural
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

signal c : STD_LOGIC_VECTOR (8 downto 0);
signal a_xor_b, a_and_b, axorb_and_c_in : STD_LOGIC_VECTOR (7 downto 0);

begin

    c(0) <= c_in;

    a_xor_b <= a xor b;
    sum <= a_xor_b xor c(7 downto 0);

    a_and_b <= a and b;
    axorb_and_c_in <= a_xor_b and c(7 downto 0);

    c(8 downto 1) <= a_and_b or axorb_and_c_in;

    c_out <= c(8);

end structural;