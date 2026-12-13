library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity dff is
    Port ( clk : in STD_LOGIC;
           d : in STD_LOGIC;
           q : out STD_LOGIC;
           q_bar : out STD_LOGIC);
end dff;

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
