


library IEEE;
use IEEE.STD_LOGIC_1164.ALL;


entity mux_4X1_1bit is
    Port ( a0 : in STD_LOGIC;
           a1 : in STD_LOGIC;
           a2 : in STD_LOGIC;
           a3 : in STD_LOGIC;
           sel : in STD_LOGIC_VECTOR (1 downto 0);
           y : out STD_LOGIC);
end mux_4X1_1bit;


architecture Structural of mux_4X1_1bit is
    component mux_2x1_1bit
        Port ( a0 : in STD_LOGIC;
               a1 : in STD_LOGIC;
               sel : in STD_LOGIC;
               y : out STD_LOGIC);
    end component;
    
    signal y0, y1: STD_LOGIC;

begin 

    
    U0: mux_2x1_1bit port map(a0 => a0, a1 => a1, sel => sel(0), y => y0);
    U1: mux_2x1_1bit port map(a0 => a2, a1 => a3, sel => sel(0), y => y1);
    U2: mux_2x1_1bit port map(a0 => y0, a1 => y1, sel => sel(1), y => y);

end Structural;