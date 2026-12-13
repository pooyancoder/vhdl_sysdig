use work.mv5_pkg.all;

entity mv5_nor is
    port (
        a : in  mv5;
        b : in  mv5;
        y : out mv5
    );
end mv5_nor;

architecture structural of mv5_nor is
    signal or_out : mv5;
begin
    u_or : entity work.mv5_or(dataflow)
        port map (a => a, b => b, y => or_out);

    u_not : entity work.mv5_not(dataflow)
        port map (a => or_out, y => y);
end structural;
