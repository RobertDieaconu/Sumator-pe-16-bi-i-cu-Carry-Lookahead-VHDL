library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_adder_16bit is
-- Testbench has no ports
end tb_adder_16bit;

architecture Behavioral of tb_adder_16bit is

    component adder_16bit
        Port (
            a    : in  STD_LOGIC_VECTOR(15 downto 0);
            b    : in  STD_LOGIC_VECTOR(15 downto 0);
            cin  : in  STD_LOGIC;
            s    : out STD_LOGIC_VECTOR(15 downto 0);
            cout : out STD_LOGIC
        );
    end component;

    signal a, b : STD_LOGIC_VECTOR(15 downto 0);
    signal cin  : STD_LOGIC;
    signal s    : STD_LOGIC_VECTOR(15 downto 0);
    signal cout : STD_LOGIC;

begin

    uut: adder_16bit
        port map (
            a => a,
            b => b,
            cin => cin,
            s => s,
            cout => cout
        );

    process
    begin
        -- Test Case 1:
        a <= "0000000000000011";
        b <= "0000000000000111";
        cin <= '0';
        wait for 100 ns;

        -- Test Case 2:
        a <= "0000000000001111";
        b <= "0000000000001111";
        cin <= '1';
        wait for 100 ns;

        -- Test Case 3:
        a <= "0111111111111111";
        b <= "0000000000000001";
        cin <= '0';
        wait for 100 ns;

        -- Test Case 4:
        a <= "1000000000000000";
        b <= "1000000000000000";
        cin <= '0';
        wait for 100 ns;

        wait;
    end process;

end Behavioral;