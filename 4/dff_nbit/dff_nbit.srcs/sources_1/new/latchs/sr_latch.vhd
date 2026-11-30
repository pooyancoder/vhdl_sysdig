----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 11/29/2026 11:17:58 PM
-- Design Name: 
-- Module Name: sr_latch - Behavioral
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

entity sr_latch is
    Port ( s : in STD_LOGIC;
           r : in STD_LOGIC;
           q : out STD_LOGIC;
           q_bar : out STD_LOGIC);
end sr_latch;

architecture Behavioral_nor_active_high of sr_latch is

    signal inner_q : std_logic := '1';
    signal inner_qbar : std_logic := '0';

begin

    inner_q    <= r nor inner_qbar;
    inner_qbar <= s nor inner_q;
    
    q     <= inner_q;
    q_bar <= inner_qbar; 

end Behavioral_nor_active_high;


architecture Behavioral_nand_active_low of sr_latch is 

    signal inner_q : std_logic := '1';
    signal inner_qbar : std_logic := '0';

begin

    inner_q    <= s nand inner_qbar;
    inner_qbar <= r nand inner_q;
    
    q      <= inner_q;
    q_bar  <= inner_qbar;

end Behavioral_nand_active_low;




