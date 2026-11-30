----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 11/30/2026 01:14:04 AM
-- Design Name: 
-- Module Name: dff - Behavioral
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

entity dff is
    Port ( clk : in STD_LOGIC;
           d : in STD_LOGIC;
           q : out STD_LOGIC;
           q_bar : out STD_LOGIC);
end dff;

architecture Structural_posedge_nand_dlatch of dff is

    signal int_q, n_clk : std_logic;

begin

    n_clk <= not clk;

    dl1 : entity work.d_latch(structural_by_nand_srlatch) 
                 port map (d     => d,
                           clk   => n_clk,
                           q     => int_q,
                           q_bar => open
                           );
       
    dl2 : entity work.d_latch(structural_by_nand_srlatch) 
                 port map (d     => int_q,
                           clk   => clk,
                           q     => q,
                           q_bar => q_bar
                           );   
       
end Structural_posedge_nand_dlatch;


architecture Structural_negedge_nand_dlatch of dff is

    signal int_q, n_clk : std_logic;

begin

    n_clk <= not clk;

    dl1 : entity work.d_latch(structural_by_nand_srlatch) 
                 port map (d     => d,
                           clk   => clk,
                           q     => int_q,
                           q_bar => open
                           );
       
    dl2 : entity work.d_latch(structural_by_nand_srlatch) 
                 port map (d     => int_q,
                           clk   => n_clk,
                           q     => q,
                           q_bar => q_bar
                           );   
       
end Structural_negedge_nand_dlatch;


architecture Structural_posedge_and_dlatch of dff is

    signal int_q, n_clk : std_logic;

begin

    n_clk <= not clk;

    dl1 : entity work.d_latch(structural_by_and_srlatch) 
                 port map (d     => d,
                           clk   => n_clk,
                           q     => int_q,
                           q_bar => open
                           );
       
    dl2 : entity work.d_latch(structural_by_and_srlatch) 
                 port map (d     => int_q,
                           clk   => clk,
                           q     => q,
                           q_bar => q_bar
                           );   
       
end Structural_posedge_and_dlatch;


architecture Structural_negedge_and_dlatch of dff is

    signal int_q, n_clk : std_logic;

begin

    n_clk <= not clk;

    dl1 : entity work.d_latch(structural_by_and_srlatch) 
                 port map (d     => d,
                           clk   => clk,
                           q     => int_q,
                           q_bar => open
                           );
       
    dl2 : entity work.d_latch(structural_by_and_srlatch) 
                 port map (d     => int_q,
                           clk   => n_clk,
                           q     => q,
                           q_bar => q_bar
                           );   
       
end Structural_negedge_and_dlatch;


architecture Behavioral_posedge of dff is 

    signal d_not : std_logic;

begin
    
    d_not <= not d;
    
    process(clk)
    begin 
        if rising_edge(clk)then
            q <= d;
            q_bar <= d_not;
        end if;
    end process;

end Behavioral_posedge;

architecture Behavioral_negedge of dff is 

    signal d_not : std_logic;

begin
    
    d_not <= not d;
    
    process(clk)
    begin 
        if falling_edge(clk)then
            q <= d;
            q_bar <= d_not;
        end if;
    end process;

end Behavioral_negedge;