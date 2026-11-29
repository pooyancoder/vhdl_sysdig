

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;


entity mux_2x1_8bit is
    Port ( a0 : in STD_LOGIC_VECTOR (7 downto 0);
           a1 : in STD_LOGIC_VECTOR (7 downto 0);
           sel : in STD_LOGIC;
           y : out STD_LOGIC_VECTOR (7 downto 0));
end mux_2x1_8bit;


architecture Structural of mux_2x1_8bit is 

    component mux_2x1_1bit
        Port ( a0 : in STD_LOGIC;
               a1 : in STD_LOGIC;
               sel : in STD_LOGIC;
               y : out STD_LOGIC);
    end component;

begin 

    mux_2x1_0 : mux_2x1_1bit port map (a0 => a0(0), a1 => a1(0), sel => sel, y => y(0));
    mux_2x1_1 : mux_2x1_1bit port map (a0 => a0(1), a1 => a1(1), sel => sel, y => y(1));
    mux_2x1_2 : mux_2x1_1bit port map (a0 => a0(2), a1 => a1(2), sel => sel, y => y(2));
    mux_2x1_3 : mux_2x1_1bit port map (a0 => a0(3), a1 => a1(3), sel => sel, y => y(3));
    mux_2x1_4 : mux_2x1_1bit port map (a0 => a0(4), a1 => a1(4), sel => sel, y => y(4));
    mux_2x1_5 : mux_2x1_1bit port map (a0 => a0(5), a1 => a1(5), sel => sel, y => y(5));
    mux_2x1_6 : mux_2x1_1bit port map (a0 => a0(6), a1 => a1(6), sel => sel, y => y(6));
    mux_2x1_7 : mux_2x1_1bit port map (a0 => a0(7), a1 => a1(7), sel => sel, y => y(7));

end Structural;