library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity adder_4bit is
    Port (
        a     : in  STD_LOGIC_VECTOR(3 downto 0);
        b     : in  STD_LOGIC_VECTOR(3 downto 0);
        cin   : in  STD_LOGIC;
        s     : out STD_LOGIC_VECTOR(3 downto 0);
        cout  : out STD_LOGIC;
        P_out : out STD_LOGIC;
        G_out : out STD_LOGIC
    );
end adder_4bit;

architecture Structural of adder_4bit is
    signal p_signal, g_signal : STD_LOGIC_VECTOR(3 downto 0);
    signal c_signal           : STD_LOGIC_VECTOR(3 downto 0);
begin
    U1: entity work.adder_1bit
        port map(
            a    => a(0),
            b    => b(0),
            cin  => cin,
            s    => s(0),
            p    => p_signal(0),
            g    => g_signal(0)
        );

    U2: entity work.adder_1bit
        port map(
            a    => a(1),
            b    => b(1),
            cin  => c_signal(0),
            s    => s(1),
            p    => p_signal(1),
            g    => g_signal(1)
        );

    U3: entity work.adder_1bit
        port map(
            a    => a(2),
            b    => b(2),
            cin  => c_signal(1),
            s    => s(2),
            p    => p_signal(2),
            g    => g_signal(2)
        );

    U4: entity work.adder_1bit
        port map(
            a    => a(3),
            b    => b(3),
            cin  => c_signal(2),
            s    => s(3),
            p    => p_signal(3),
            g    => g_signal(3)
        );

    U5: entity work.transport_anticipation
        port map(
            p_in  => p_signal,
            g_in  => g_signal,
            cin   => cin,
            c     => c_signal,
            P     => P_out,
            G     => G_out
        );

    cout <= c_signal(3);
end Structural;
