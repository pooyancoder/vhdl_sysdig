library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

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
