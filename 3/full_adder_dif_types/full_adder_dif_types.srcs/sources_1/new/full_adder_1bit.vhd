----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 11/15/2026 08:51:05 PM
-- Design Name: 
-- Module Name: full_adder_1bit - Behavioral
-- Project Name: 
-- Target Devices: 
-- Tool Versions: 
-- Description: 
-- 
-- Dependencies: 
-- 
-- Revision:
-- Revision 0.01 - File Created
-- Additional Comments:
-- 
----------------------------------------------------------------------------------


library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity half_adder is
    Port ( a : in STD_LOGIC;
           b : in STD_LOGIC;
           cout : out STD_LOGIC;
           sum : out STD_LOGIC);
end half_adder;

architecture dataflow of half_adder is

begin

    sum <= a xor b;
    cout <= a and b;

end dataflow;


library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity full_adder_1bit is
    Port ( cin : in STD_LOGIC;
           a : in STD_LOGIC;
           b : in STD_LOGIC;
           cout : out STD_LOGIC;
           sum : out STD_LOGIC);
end full_adder_1bit;


architecture dataflow of full_adder_1bit is

signal a_and_b, a_xor_b, cin_and_a_xor_b : STD_LOGIC;

begin

    a_and_b <= a and b;
    a_xor_b <= a xor b;
    cin_and_a_xor_b <= cin and a_xor_b;

    sum <= a_xor_b xor cin;
    cout <= a_and_b or cin_and_a_xor_b;


end dataflow;



architecture structural of full_adder_1bit is 

    component half_adder is
        Port ( a : in STD_LOGIC;
               b : in STD_LOGIC;
               cout : out STD_LOGIC;
               sum : out STD_LOGIC);
    end component;

    signal sum1, sum2, cout1, cout2 : STD_LOGIC;

begin

    ha1: half_adder port map (a => a, b => b, cout => cout1, sum => sum1);
    ha2: half_adder port map (a => sum1, b => cin, cout => cout2, sum => sum2);

    cout <= cout1 or cout2;
    sum <= sum2;



end structural;

architecture numeric_behavieral of full_adder_1bit is

    signal a_u, b_u, c_u : unsigned(1 downto 0);
    signal temp_sum      : unsigned(1 downto 0);

begin

    a_u <= '0' & a;
    b_u <= '0' & b;
    c_u <= '0' & cin;

    temp_sum <= a_u + b_u + c_u;

    sum  <= temp_sum(0);
    cout <= temp_sum(1);

end numeric_behavieral;


architecture if_behavioral of full_adder_1bit is

begin
    
    process(a, b, cin)
    begin

        if (a = '0' and b = '0' and cin = '0') then
            sum <= '0';
            cout <= '0';
        elsif (a = '0' and b = '0' and cin = '1') then
            sum <= '1';
            cout <= '0';
        elsif (a = '0' and b = '1' and cin = '0') then
            sum <= '1';
            cout <= '0';
        elsif (a = '0' and b = '1' and cin = '1') then
            sum <= '0';
            cout <= '1';
        elsif (a = '1' and b = '0' and cin = '0') then
            sum <= '1';
            cout <= '0';
        elsif (a = '1' and b = '0' and cin = '1') then
            sum <= '0';
            cout <= '1';
        elsif (a = '1' and b = '1' and cin = '0') then
            sum <= '0';
            cout <= '1';
        elsif (a = '1' and b = '1' and cin = '1') then
            sum <= '1';
            cout <= '1';
        else
            sum <= 'X';
            cout <= 'X';
        end if;

    end process;

end if_behavioral;


architecture case_behavieral of full_adder_1bit is

    signal abc : std_logic_vector(2 downto 0);

begin

    abc <= a & b & cin;

    process (abc)
    begin
        case abc is
            when "000" =>
                sum  <= '0';
                cout <= '0';
            when "001" =>
                sum  <= '1';
                cout <= '0';
            when "010" =>
                sum  <= '1';
                cout <= '0';
            when "011" =>
                sum  <= '0';
                cout <= '1';
            when "100" =>
                sum  <= '1';
                cout <= '0';
            when "101" =>
                sum  <= '0';
                cout <= '1';
            when "110" =>
                sum  <= '0';
                cout <= '1';
            when "111" =>
                sum  <= '1';
                cout <= '1';
            when others =>
                sum  <= 'X';
                cout <= 'X';
        end case;
    end process;

end case_behavieral;



architecture when_else of full_adder_1bit is

    signal abc : std_logic_vector(2 downto 0);

begin

    abc <= a & b & cin;

    sum <= '0' when abc = "000" else
           '1' when abc = "001" else
           '1' when abc = "010" else
           '0' when abc = "011" else
           '1' when abc = "100" else
           '0' when abc = "101" else
           '0' when abc = "110" else
           '1' when abc = "111" else
           'X';

    cout <= '0' when abc = "000" else
            '0' when abc = "001" else
            '0' when abc = "010" else
            '1' when abc = "011" else
            '0' when abc = "100" else
            '1' when abc = "101" else
            '1' when abc = "110" else
            '1' when abc = "111" else
            'X';

end when_else;


architecture with_select of full_adder_1bit is

    signal abc : std_logic_vector(2 downto 0);  

begin

    abc <= a & b & cin;

    with abc select
        sum <= '0' when "000",
               '1' when "001",
               '1' when "010",
               '0' when "011",
               '1' when "100",
               '0' when "101",
               '0' when "110",
               '1' when "111",
               'X' when others;

    with abc select
        cout <= '0' when "000",
                '0' when "001",
                '0' when "010",
                '1' when "011",
                '0' when "100",
                '1' when "101",
                '1' when "110",
                '1' when "111",
                'X' when others;

end with_select;