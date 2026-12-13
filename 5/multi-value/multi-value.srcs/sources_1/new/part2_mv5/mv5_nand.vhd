use work.mv5_pkg.all;

entity mv5_nand is
    port (
        a : in  mv5;
        b : in  mv5;
        y : out mv5
    );
end mv5_nand;

architecture structural of mv5_nand is
    signal and_out : mv5;
begin
    u_and : entity work.mv5_and(dataflow)
        port map (a => a, b => b, y => and_out);

    u_not : entity work.mv5_not(dataflow)
        port map (a => and_out, y => y);
end structural;
