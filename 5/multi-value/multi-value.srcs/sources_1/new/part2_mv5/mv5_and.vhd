use work.mv5_pkg.all;

entity mv5_and is
    port (
        a : in  mv5;
        b : in  mv5;
        y : out mv5
    );
end mv5_and;

architecture dataflow of mv5_and is
begin
    y <= mv5_and_fn(a, b);
end dataflow;
