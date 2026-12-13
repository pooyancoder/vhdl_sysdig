use work.mv5_pkg.all;

entity mv5_or is
    port (
        a : in  mv5;
        b : in  mv5;
        y : out mv5
    );
end mv5_or;

architecture dataflow of mv5_or is
begin
    y <= mv5_or_fn(a, b);
end dataflow;
