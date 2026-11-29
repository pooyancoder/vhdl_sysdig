

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;


entity mux_8x1_1bit is
    Port ( a0 : in STD_LOGIC;
           a1 : in STD_LOGIC;
           a2 : in STD_LOGIC;
           a3 : in STD_LOGIC;
           a4 : in STD_LOGIC;
           a5 : in STD_LOGIC;
           a6 : in STD_LOGIC;
           a7 : in STD_LOGIC;
           sel : in STD_LOGIC_VECTOR (2 downto 0);
           y : out STD_LOGIC);
end mux_8x1_1bit;

architecture Structural_by_2X1 of mux_8X1_1bit is 

    component mux_2x1_1bit
        Port ( a0 : in STD_LOGIC;
               a1 : in STD_LOGIC;
               sel : in STD_LOGIC;
               y : out STD_LOGIC);
    end component;

    signal y0, y1, y2, y3, y4, y5, y6 : STD_LOGIC;

begin 

    mux_2x1_0 : mux_2x1_1bit port map (a0 => a0, a1 => a1, sel => sel(0), y => y0);
    mux_2x1_1 : mux_2x1_1bit port map (a0 => a2, a1 => a3, sel => sel(0), y => y1);
    mux_2x1_2 : mux_2x1_1bit port map (a0 => a4, a1 => a5, sel => sel(0), y => y2);
    mux_2x1_3 : mux_2x1_1bit port map (a0 => a6, a1 => a7, sel => sel(0), y => y3);
    mux_2x1_4 : mux_2x1_1bit port map (a0 => y0, a1 => y1, sel => sel(1), y => y4);
    mux_2x1_5 : mux_2x1_1bit port map (a0 => y2, a1 => y3, sel => sel(1), y => y5);
    mux_2x1_6 : mux_2x1_1bit port map (a0 => y4, a1 => y5, sel => sel(2), y => y6);

    y <= y6;

end Structural_by_2X1;


architecture Structural_by_4X1 of mux_8X1_1bit is 

    component mux_4X1_1bit
        Port ( a0 : in STD_LOGIC;
               a1 : in STD_LOGIC;
               a2 : in STD_LOGIC;
               a3 : in STD_LOGIC;
               sel : in STD_LOGIC_VECTOR (1 downto 0);
               y : out STD_LOGIC);
    end component;

    component mux_2x1_1bit
        Port ( a0 : in STD_LOGIC;
               a1 : in STD_LOGIC;
               sel : in STD_LOGIC;
               y : out STD_LOGIC);
    end component;

    signal y0, y1, y2: STD_LOGIC;
 
begin 


    mux_4x1_0 : mux_4X1_1bit port map (a0 => a0, a1 => a1, a2 => a2, a3 => a3, sel => sel(1 downto 0), y => y0);
    mux_4x1_1 : mux_4X1_1bit port map (a0 => a4, a1 => a5, a2 => a6, a3 => a7, sel => sel(1 downto 0), y => y1);
    mux_2x1_0 : mux_2x1_1bit port map (a0 => y0, a1 => y1, sel => sel(2), y => y2);

    y <= y2;

end Structural_by_4X1;