library ieee;
use ieee.std_logic_1164.all;

entity ripple_add8 is
    port(
        a, b : in  std_logic_vector(7 downto 0);
        cin  : in  std_logic;
        s    : out std_logic_vector(7 downto 0);
        cout : out std_logic
    );
end entity;

architecture arch_ripple_add of ripple_add8 is
    signal c : std_logic_vector(8 downto 0);
begin
    c(0) <= cin;

    gen_fa: for i in 0 to 7 generate
        fa: entity work.full_adder
            port map (
                a    => a(i),
                b    => b(i),
                cin  => c(i),
                sum  => s(i),
                cout => c(i + 1)
            );
    end generate;

    cout <= c(8);
end architecture;