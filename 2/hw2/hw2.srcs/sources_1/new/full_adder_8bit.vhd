----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 11/08/2026 08:07:30 PM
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
use IEEE.NUMERIC_STD.ALL;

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

architecture Behavioral of full_adder_8bit is

    signal temp  : unsigned(8 downto 0);   -- نتیجه ۹ بیتی
    signal c_vec : unsigned(8 downto 0);   -- c_in به شکل عدد ۹ بیتی

begin

    -- c_in را به عدد ۹ بیتی تبدیل می‌کنیم (0 یا 1)
    c_vec <= (0 => c_in, others => '0');

    -- جمع با یک بیت گسترش از چپ
    temp <= ('0' & unsigned(a)) + ('0' & unsigned(b)) + c_vec;

    sum   <= std_logic_vector(temp(7 downto 0));
    c_out <= temp(8);

end Behavioral;
