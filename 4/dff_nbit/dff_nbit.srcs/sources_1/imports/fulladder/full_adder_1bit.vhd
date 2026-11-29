----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 11/04/2026 08:23:48 AM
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
    Port ( A : in STD_LOGIC;
           B : in STD_LOGIC;
           Cin : in STD_LOGIC;
           Sum : out STD_LOGIC;
           Cout : out STD_LOGIC);
end full_adder_1bit;

architecture dataflow of full_adder_1bit is

    signal a_and_b, a_xor_b, cin_and_axorb : STD_LOGIC;

begin

    a_and_b <= A and B;
    a_xor_b <= A xor B;
    cin_and_axorb <= Cin and a_xor_b;

    Sum <= a_xor_b xor Cin;
    Cout <= a_and_b or cin_and_axorb;

end dataflow;