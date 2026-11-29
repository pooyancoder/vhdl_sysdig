----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 11/29/2026 11:29:10 PM
-- Design Name: 
-- Module Name: clk_sr_latch - Behavioral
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

entity clk_sr_latch is
    Port ( clk : in STD_LOGIC;
           s : in STD_LOGIC;
           r : in STD_LOGIC;
           q : out STD_LOGIC;
           q_bar : out STD_LOGIC);
end clk_sr_latch;

architecture Stractural_and_active_high of clk_sr_latch is

    signal s_and, r_and : std_logic;

begin

    s_and <= s and clk;
    r_and <= r and clk;
    
    sr_latch : entity work.sr_latch(Behavioral_nor_active_high)
            port map (s => s_and,
                      r => r_and,
                      q => q, 
                      q_bar => q_bar
            );
            
end Stractural_and_active_high;

--the sr_latch is active low but using the clock makes it active high (1 is active)

architecture Stractural_nand_active_high of clk_sr_latch is 

    signal s_nand, r_nand : std_logic;    

begin

    s_nand <= s nand clk;
    r_nand <= r nand clk;
    
    sr_latch : entity work.sr_latch(Behavioral_nand_active_low)
            port map (s => s_nand,
                      r => r_nand,
                      q => q, 
                      q_bar => q_bar
            );

end Stractural_nand_active_high;
