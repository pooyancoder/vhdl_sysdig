----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 11/30/2026 12:44:38 AM
-- Design Name: 
-- Module Name: d_latch - Behavioral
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

entity d_latch is
    Port ( d : in STD_LOGIC;
           clk : in std_logic;
           q : out STD_LOGIC;
           q_bar : out STD_LOGIC);
end d_latch;

architecture structural_by_nand_srlatch of d_latch is

    signal d_not : std_logic;

begin

    d_not <= not d;
    
    csrl : entity work.clk_sr_latch(Stractural_nand_active_high)
        port map ( clk => clk,
                   s => d,
                   r => d_not,
                   q => q,
                   q_bar => q_bar 
                  );

end structural_by_nand_srlatch;


architecture structural_by_and_srlatch of d_latch is

    signal d_not : std_logic;

begin

    d_not <= not d;
    
    csrl : entity work.clk_sr_latch(Stractural_and_active_high)
        port map ( clk => clk,
                   s => d,
                   r => d_not,
                   q => q,
                   q_bar => q_bar 
                  );

end structural_by_and_srlatch;