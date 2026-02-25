library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity adder_16bit is
    Port (
        a    : in  STD_LOGIC_VECTOR(15 downto 0);
        b    : in  STD_LOGIC_VECTOR(15 downto 0);
        cin  : in  STD_LOGIC;
        s    : out STD_LOGIC_VECTOR(15 downto 0);
        cout : out STD_LOGIC
    );
end adder_16bit;

architecture Structural of adder_16bit is
    signal P, G : STD_LOGIC_VECTOR(3 downto 0);
    signal c    : STD_LOGIC_VECTOR(3 downto 0);
begin
    U1: entity work.adder_4bit
        port map(
            a    => a(3 downto 0),
            b    => b(3 downto 0),
            cin  => cin,
            s    => s(3 downto 0),
            cout => c(0),
            P_out => P(0),
            G_out => G(0)
        );

    U2: entity work.adder_4bit
        port map(
            a    => a(7 downto 4),
            b    => b(7 downto 4),
            cin  => c(0),
            s    => s(7 downto 4),
            cout => c(1),
            P_out => P(1),
            G_out => G(1)
        );

    U3: entity work.adder_4bit
        port map(
            a    => a(11 downto 8),
            b    => b(11 downto 8),
            cin  => c(1),
            s    => s(11 downto 8),
            cout => c(2),
            P_out => P(2),
            G_out => G(2)
        );

    U4: entity work.adder_4bit
        port map(
            a    => a(15 downto 12),
            b    => b(15 downto 12),
            cin  => c(2),
            s    => s(15 downto 12),
            cout => c(3),
            P_out => P(3),
            G_out => G(3)
        );
        
    U5: entity work.transport_anticipation
        port map(
            p_in  => P,
            g_in  => G,
            cin   => cin,
            c     => c,
            P     => open,
            G     => open
        );

    cout <= c(3);
end Structural;
