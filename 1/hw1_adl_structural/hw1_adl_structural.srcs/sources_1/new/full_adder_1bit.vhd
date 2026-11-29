----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 11/05/2026 01:40:40 AM
-- Design Name: 
-- Module Name: full_adder_1bit - structural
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

entity full_adder_1bit is
    Port ( c_in : in STD_LOGIC;
           a : in STD_LOGIC;
           b : in STD_LOGIC;
           sum : out STD_LOGIC;
           c_out : out STD_LOGIC);
end full_adder_1bit;

architecture structural of full_adder_1bit is

signal a_xor_b, a_and_b, axorb_and_c_in : STD_LOGIC;

begin

    a_xor_b <= a xor b;
    sum <= a_xor_b xor c_in;

    a_and_b <= a and b;
    axorb_and_c_in <= a_xor_b and c_in;

    c_out <= a_and_b or axorb_and_c_in;

end structural;