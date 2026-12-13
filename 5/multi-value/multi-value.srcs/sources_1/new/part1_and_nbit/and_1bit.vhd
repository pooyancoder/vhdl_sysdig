library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity and_1bit is
    port (
        a : in  std_logic;
        b : in  std_logic;
        y : out std_logic
    );
end and_1bit;

architecture dataflow of and_1bit is
begin
    y <= a and b;
end dataflow;
