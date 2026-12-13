use work.mv5_pkg.all;

entity mv5_xor is
    port (
        a : in  mv5;
        b : in  mv5;
        y : out mv5
    );
end mv5_xor;

architecture structural of mv5_xor is
    signal not_a, not_b   : mv5;
    signal a_and_nb       : mv5;
    signal na_and_b       : mv5;
begin
    u_not_a : entity work.mv5_not(dataflow)
        port map (a => a, y => not_a);

    u_not_b : entity work.mv5_not(dataflow)
        port map (a => b, y => not_b);

    u_and1 : entity work.mv5_and(dataflow)
        port map (a => a, b => not_b, y => a_and_nb);

    u_and2 : entity work.mv5_and(dataflow)
        port map (a => not_a, b => b, y => na_and_b);

    u_or : entity work.mv5_or(dataflow)
        port map (a => a_and_nb, b => na_and_b, y => y);
end structural;
