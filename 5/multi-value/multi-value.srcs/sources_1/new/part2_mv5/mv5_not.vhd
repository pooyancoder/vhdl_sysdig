use work.mv5_pkg.all;

entity mv5_not is
    port (
        a : in  mv5;
        y : out mv5
    );
end mv5_not;

architecture dataflow of mv5_not is
begin
    y <= mv5_not_fn(a);
end dataflow;
