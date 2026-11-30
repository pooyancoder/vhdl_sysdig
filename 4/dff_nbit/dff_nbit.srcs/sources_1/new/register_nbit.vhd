----------------------------------------------------------------------------------
-- Module Name: reg_nbit - n-bit register with output enable (tri-state outputs)
--   clk : clock (rising edge)
--   rst : reset, active high (clears the stored value to zeros)
--   oe  : output enable. '1' -> q shows the stored value, '0' -> q = 'Z'
--   d   : n-bit parallel data input
--   q   : n-bit tri-state output
-- The flip-flops sample d on every rising edge, oe only controls the output.
----------------------------------------------------------------------------------

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity reg_nbit is
    generic (
        n : integer := 8
    );
    port (
        clk : in  std_logic;
        rst : in  std_logic;
        oe  : in  std_logic;
        d   : in  std_logic_vector(n-1 downto 0);
        q   : out std_logic_vector(n-1 downto 0)
    );
end reg_nbit;


-- Asynchronous reset
architecture Behavioral_async of reg_nbit is
    signal q_int : std_logic_vector(n-1 downto 0);
begin

    process (clk, rst)
    begin
        if rst = '1' then
            q_int <= (others => '0');
        elsif rising_edge(clk) then
            q_int <= d;
        end if;
    end process;

    q <= q_int when oe = '1' else (others => 'Z');

end Behavioral_async;


-- Synchronous reset
architecture Behavioral_sync of reg_nbit is
    signal q_int : std_logic_vector(n-1 downto 0);
begin

    process (clk)
    begin
        if rising_edge(clk) then
            if rst = '1' then
                q_int <= (others => '0');
            else
                q_int <= d;
            end if;
        end if;
    end process;

    q <= q_int when oe = '1' else (others => 'Z');

end Behavioral_sync;


-- Structural: n flip-flops (reset_dff, async) + n tri-state buffers, like the figure.
-- Requires entity reset_dff with architecture Asyncronous in the project.
architecture Structural_async of reg_nbit is
    signal q_int : std_logic_vector(n-1 downto 0);
begin

    gen_reg : for i in 0 to n-1 generate

        ff : entity work.reset_dff(Asyncronous)
            port map (
                clk   => clk,
                d     => d(i),
                rst   => rst,
                q     => q_int(i),
                q_bar => open
            );

        q(i) <= q_int(i) when oe = '1' else 'Z';   -- tri-state buffer

    end generate gen_reg;

end Structural_async;


-- Structural with synchronous reset: same as above but using reset_dff(Syncronous).
-- Requires entity reset_dff with architecture Syncronous in the project.
architecture Structural_sync of reg_nbit is
    signal q_int : std_logic_vector(n-1 downto 0);
begin

    gen_reg : for i in 0 to n-1 generate

        ff : entity work.reset_dff(Syncronous)
            port map (
                clk   => clk,
                d     => d(i),
                rst   => rst,
                q     => q_int(i),
                q_bar => open
            );

        q(i) <= q_int(i) when oe = '1' else 'Z';   -- tri-state buffer

    end generate gen_reg;

end Structural_sync;


-- Structural with synchronous reset flip-flops.
-- Requires entity reset_dff with architecture Syncronous in the project.
architecture Structural_sync of reg_nbit is
    signal q_int : std_logic_vector(n-1 downto 0);
begin

    gen_reg : for i in 0 to n-1 generate

        ff : entity work.reset_dff(Syncronous)
            port map (
                clk   => clk,
                d     => d(i),
                rst   => rst,
                q     => q_int(i),
                q_bar => open
            );

        q(i) <= q_int(i) when oe = '1' else 'Z';   -- tri-state buffer

    end generate gen_reg;

end Structural_sync;