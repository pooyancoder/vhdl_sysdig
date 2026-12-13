library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity sr_latch is
    Port ( s : in STD_LOGIC;
           r : in STD_LOGIC;
           q : out STD_LOGIC;
           q_bar : out STD_LOGIC);
end sr_latch;

architecture Behavioral_nor_active_high of sr_latch is
begin

    process(s, r)
    begin
        if (s = '1' and r = '0') then
            q     <= '1';
            q_bar <= '0';
        elsif (s = '0' and r = '1') then
            q     <= '0';
            q_bar <= '1';
        elsif (s = '1' and r = '1') then
            q     <= '0';
            q_bar <= '0';
        end if;
    end process;

end Behavioral_nor_active_high;


architecture Behavioral_nand_active_low of sr_latch is
begin

    process(s, r)
    begin
        if (s = '0' and r = '1') then
            q     <= '1';
            q_bar <= '0';
        elsif (s = '1' and r = '0') then
            q     <= '0';
            q_bar <= '1';
        elsif (s = '0' and r = '0') then
            q     <= '1';
            q_bar <= '1';
        end if;
    end process;

end Behavioral_nand_active_low;
