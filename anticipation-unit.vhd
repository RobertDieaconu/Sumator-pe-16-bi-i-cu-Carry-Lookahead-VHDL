library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity transport_anticipation is
    Port (
        p_in   : in STD_LOGIC_VECTOR(3 downto 0);
        g_in   : in STD_LOGIC_VECTOR(3 downto 0);
        cin    : in STD_LOGIC;
        c      : out STD_LOGIC_VECTOR(3 downto 0);
        P      : out STD_LOGIC;
        G      : out STD_LOGIC
    );
end transport_anticipation;

architecture Behavioral of transport_anticipation is
begin
    c(0) <= g_in(0) or (p_in(0) and cin);
    c(1) <= g_in(1) or (p_in(1) and g_in(0)) or (p_in(1) and p_in(0) and cin);
    c(2) <= g_in(2) or (p_in(2) and g_in(1)) or (p_in(2) and p_in(1) and g_in(0)) or (p_in(2) and p_in(1) and p_in(0) and cin);
    c(3) <= g_in(3) or (p_in(3) and g_in(2)) or (p_in(3) and p_in(2) and g_in(1)) or (p_in(3) and p_in(2) and p_in(1) and g_in(0)) or (p_in(3) and p_in(2) and p_in(1) and p_in(0) and cin);

    P <= p_in(3) and p_in(2) and p_in(1) and p_in(0);
    G <= g_in(3) or (p_in(3) and g_in(2)) or (p_in(3) and p_in(2) and g_in(1)) or (p_in(3) and p_in(2) and p_in(1) and g_in(0));
end Behavioral;
