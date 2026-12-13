library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity d_latch is
    Port (
        d     : in  STD_LOGIC;
        clk   : in  STD_LOGIC;
        q     : out STD_LOGIC;
        q_bar : out STD_LOGIC
    );
end d_latch;

architecture structural_by_nand_srlatch of d_latch is
    signal d_bar, s_n, r_n : STD_LOGIC;
    signal q_int, qb_int   : STD_LOGIC;
begin
    d_bar  <= not d;
    s_n    <= d nand clk;
    r_n    <= d_bar nand clk;

    q_int  <= s_n nand qb_int;
    qb_int <= r_n nand q_int;

    q      <= q_int;
    q_bar  <= qb_int;
end structural_by_nand_srlatch;

architecture structural_by_and_srlatch of d_latch is
    signal d_bar, s, r   : STD_LOGIC;
    signal q_int, qb_int : STD_LOGIC;
begin
    d_bar  <= not d;
    s      <= d and clk;
    r      <= d_bar and clk;

    q_int  <= r nor qb_int;
    qb_int <= s nor q_int;

    q      <= q_int;
    q_bar  <= qb_int;
end structural_by_and_srlatch;
