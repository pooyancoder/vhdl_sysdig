library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity and_nbit is
    generic (
        n : integer := 4
    );
    port (
        a : in  std_logic_vector(n - 1 downto 0);
        b : in  std_logic_vector(n - 1 downto 0);
        y : out std_logic_vector(n - 1 downto 0)
    );
end and_nbit;

architecture structural of and_nbit is
begin

    gen_and : for i in 0 to n - 1 generate
        u_and : entity work.and_1bit(dataflow)
            port map (
                a => a(i),
                b => b(i),
                y => y(i)
            );
    end generate gen_and;

end structural;
