

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;


entity mux_4x1_8bit is
    Port ( a0 : in STD_LOGIC_VECTOR (7 downto 0);
           a1 : in STD_LOGIC_VECTOR (7 downto 0);
           a2 : in STD_LOGIC_VECTOR (7 downto 0);
           a3 : in STD_LOGIC_VECTOR (7 downto 0);
           sel : in STD_LOGIC_VECTOR (1 downto 0);
           y : out STD_LOGIC_VECTOR (7 downto 0));
end mux_4x1_8bit;


architecture Structural of mux_4x1_8bit is 

    component mux_2x1_8bit
        Port ( a0 : in STD_LOGIC_VECTOR (7 downto 0);
               a1 : in STD_LOGIC_VECTOR (7 downto 0);
               sel : in STD_LOGIC;
               y : out STD_LOGIC_VECTOR (7 downto 0));
    end component;

    signal y0, y1 : STD_LOGIC_VECTOR (7 downto 0);

begin 

    mux_2x1_0 : mux_2x1_8bit port map (a0 => a0, a1 => a1, sel => sel(0), y => y0);
    mux_2x1_1 : mux_2x1_8bit port map (a0 => a2, a1 => a3, sel => sel(0), y => y1);
    mux_2x1_2 : mux_2x1_8bit port map (a0 => y0, a1 => y1, sel => sel(1), y => y);

end Structural;

