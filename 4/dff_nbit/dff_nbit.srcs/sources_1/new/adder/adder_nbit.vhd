library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity full_adder_nbit is 
       generic(n : integer :=8 );
       port(a : in std_logic_vector (n-1 downto 0);
            b : in std_logic_vector (n-1 downto 0);
            cin : in std_logic;
            sum : out std_logic_vector (n-1 downto 0);
            cout : out std_logic
            );
       
end full_adder_nbit;


architecture structural of full_adder_nbit is 

    signal carry : std_logic_vector (n downto 0);

begin 

    carry(0) <= cin;
    kosam_khiar : for i in 0 to n-1 generate
    
        full : entity work.full_adder_1bit(dataflow)
            port map(A => a(i),
                     B => b(i),
                     Cin => carry(i),
                     Sum => sum(i),
                     Cout => carry(i+1)
                        );
        
    end generate kosam_khiar;
    
    cout <= carry(n);
    
end structural; 