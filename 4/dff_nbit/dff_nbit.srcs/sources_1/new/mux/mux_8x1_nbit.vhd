

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity mux_8x1_nbit is
    generic (n : integer := 8);
    port ( a0 : in STD_LOGIC_VECTOR(n-1 downto 0);
           a1 : in STD_LOGIC_VECTOR(n-1 downto 0);
           a2 : in STD_LOGIC_VECTOR(n-1 downto 0);
           a3 : in STD_LOGIC_VECTOR(n-1 downto 0);
           a4 : in STD_LOGIC_VECTOR(n-1 downto 0);
           a5 : in STD_LOGIC_VECTOR(n-1 downto 0);
           a6 : in STD_LOGIC_VECTOR(n-1 downto 0);
           a7 : in STD_LOGIC_VECTOR(n-1 downto 0);
           sel : in STD_LOGIC_VECTOR (2 downto 0);
           y : out STD_LOGIC_VECTOR(n-1 downto 0));
end mux_8x1_nbit;

architecture structural of mux_8x1_nbit is 

	-- component mux_8x1_1bit is 
	-- 	port(a0 : in std_logic;
	-- 	     a1 : in std_logic;
	-- 	     a2 : in std_logic;
	-- 	     a3 : in std_logic;
	-- 	     a4 : in std_logic;
	-- 	     a5 : in std_logic;
	-- 	     a6 : in std_logic;
	-- 	     a7 : in std_logic;
	-- 	     sel : in std_logic_vector (2 downto 0);
	-- 	     y : out std_logic
	-- 		);
	-- end component;

begin

	mux_gen : for i in 0 to n-1 generate
		
		mux : entity work.mux_8x1_1bit(Structural_by_2X1)

			port map (a0 => a0(i),
				  a1 => a1(i),
				  a2 => a2(i),
				  a3 => a3(i),
				  a4 => a4(i),
   				  a5 => a5(i),
				  a6 => a6(i),
				  a7 => a7(i),
				  sel => sel,
				  y => y(i)
					);
	
	end generate mux_gen;


end structural;


