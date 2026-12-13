use work.mv5_pkg.all;

entity mv5_gates_top is
    port (
        a      : in  mv5;
        b      : in  mv5;
        y_not  : out mv5;
        y_and  : out mv5;
        y_or   : out mv5;
        y_nand : out mv5;
        y_nor  : out mv5;
        y_xor  : out mv5
    );
end mv5_gates_top;

architecture structural of mv5_gates_top is
begin
    u_not  : entity work.mv5_not(dataflow)   port map (a => a, y => y_not);
    u_and  : entity work.mv5_and(dataflow)   port map (a => a, b => b, y => y_and);
    u_or   : entity work.mv5_or(dataflow)    port map (a => a, b => b, y => y_or);
    u_nand : entity work.mv5_nand(structural) port map (a => a, b => b, y => y_nand);
    u_nor  : entity work.mv5_nor(structural)  port map (a => a, b => b, y => y_nor);
    u_xor  : entity work.mv5_xor(structural)  port map (a => a, b => b, y => y_xor);
end structural;
