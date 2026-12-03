library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity partial_bits_multiplier is
    port(
        a, b : in  std_logic_vector(3 downto 0);
        p    : out std_logic_vector(7 downto 0)
    );
end entity;

architecture arch_multiplier_bits of partial_bits_multiplier is
    signal pp0, pp1, pp2, pp3 : std_logic_vector(7 downto 0);
    signal s1, s2             : std_logic_vector(7 downto 0);
    signal c1, c2, c3         : std_logic;
begin
    pp0 <= "0000" & (a and (a'range => b(0)));
    pp1 <= "000"  & (a and (a'range => b(1))) & "0";
    pp2 <= "00"   & (a and (a'range => b(2))) & "00";
    pp3 <= "0"    & (a and (a'range => b(3))) & "000";

    soma1: entity work.ripple_add8
        port map (a => pp0, b => pp1, cin => '0', s => s1, cout => c1);

    soma2: entity work.ripple_add8
        port map (a => s1, b => pp2, cin => '0', s => s2, cout => c2);

    soma3: entity work.ripple_add8
        port map (a => s2, b => pp3, cin => '0', s => p, cout => c3);

end architecture;