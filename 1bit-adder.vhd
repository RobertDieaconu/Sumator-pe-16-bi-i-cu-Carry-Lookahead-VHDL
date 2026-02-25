library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity adder_1bit is
    Port (
        a   : in STD_LOGIC;
        b   : in STD_LOGIC;
        cin : in STD_LOGIC;
        s   : out STD_LOGIC;
        p   : out STD_LOGIC;
        g   : out STD_LOGIC
    );
end adder_1bit;

architecture Behavioral of adder_1bit is
begin
    p <= a XOR b;
    g <= a AND b;
    s <= (a XOR b) XOR cin;
end Behavioral;
