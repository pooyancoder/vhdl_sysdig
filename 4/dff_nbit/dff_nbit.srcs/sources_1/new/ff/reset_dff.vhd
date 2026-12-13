library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity reset_dff is
    generic (
        IS_SYNC : boolean := false
    );
    Port ( clk   : in  STD_LOGIC;
           d     : in  STD_LOGIC;
           rst   : in  STD_LOGIC;
           q     : out STD_LOGIC;
           q_bar : out STD_LOGIC);
end reset_dff;

architecture Behavioral of reset_dff is
begin

    gen_async : if not IS_SYNC generate
        process (clk, rst)
        begin
            if rst = '1' then
                q     <= '0';
                q_bar <= '1';
            elsif rising_edge(clk) then
                q     <= d;
                q_bar <= not d;
            end if;
        end process;
    end generate gen_async;

    gen_sync : if IS_SYNC generate
        process (clk)
        begin
            if rising_edge(clk) then
                if rst = '1' then
                    q     <= '0';
                    q_bar <= '1';
                else
                    q     <= d;
                    q_bar <= not d;
                end if;
            end if;
        end process;
    end generate gen_sync;

end Behavioral;
