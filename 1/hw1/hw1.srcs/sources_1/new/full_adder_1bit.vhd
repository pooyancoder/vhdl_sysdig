----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 11/04/2026 08:23:48 AM
-- Design Name: 
-- Module Name: full_adder_1bit - structural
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

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity and_gate is 
        port (a : in std_logic;
              b : in std_logic;
              y : out std_logic);
end and_gate;

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity or_gate is
        port (a : in std_logic;
              b : in std_logic;
              y : out std_logic);
end or_gate;

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity xor_gate is 
        port (a : in std_logic;
              b : in std_logic;
              y : out std_logic);
end xor_gate;

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity full_adder_1bit is 
       port (c_in : in std_logic;
              a    : in std_logic;
              b    : in std_logic;
              c_out: out std_logic;
              sum  : out std_logic);
end full_adder_1bit;


architecture dataflow of and_gate is 
begin 

y<= a and b;

end dataflow;

architecture dataflow of or_gate is 
begin 

y<= a or b;

end dataflow;

architecture dataflow of xor_gate is 
begin 

y<= a xor b;

end dataflow;


architecture structural of full_adder_1bit is

    component and_gate is
        port (
            a, b : in std_logic;
            y    : out std_logic
        );
    end component;

    component or_gate is
        port (
            a, b : in std_logic;
            y    : out std_logic
        );
    end component;

    component xor_gate is
        port (
            a, b : in std_logic;
            y    : out std_logic
        );
    end component;

    signal a_and_b, a_xor_b, c_and_axorb : std_logic;

begin

    G1: and_gate
        port map (
            a => a,
            b => b,
            y => a_and_b
        );

    G2: xor_gate
        port map (
            a => a,
            b => b,
            y => a_xor_b
        );

    G3: and_gate
        port map (
            a => c_in,
            b => a_xor_b,
            y => c_and_axorb
        );

    G4: or_gate
        port map (
            a => a_and_b,
            b => c_and_axorb,
            y => c_out
        );

    G5: xor_gate
        port map (
            a => c_in,
            b => a_xor_b,
            y => sum
        );

end structural;