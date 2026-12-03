library ieee;
use ieee.std_logic_1164.all;

entity celula is
    port(
        a0, a1 : in  std_logic_vector(3 downto 0);
        b0, b1 : in  std_logic_vector(3 downto 0);
        c      : out std_logic_vector(7 downto 0)
    );
end entity;

architecture arch_celula of celula is
    signal p0, p1 : std_logic_vector(7 downto 0);
begin
    mul0: entity work.partial_bits_multiplier
        port map (a => a0, b => b0, p => p0);

    mul1: entity work.partial_bits_multiplier
        port map (a => a1, b => b1, p => p1);

    soma: entity work.ripple_add8
        port map (a => p0, b => p1, cin => '0', s => c, cout => open);
end architecture;

library ieee;
use ieee.std_logic_1164.all;

entity top is
    port(
        A : in  work.matrix_type.matrix;
        B : in  work.matrix_type.matrix;
        C : out work.matrix_result.matrix
    );
end entity;

architecture arch_top of top is
begin
    cel00: entity work.celula
        port map (a0 => A(0, 0), a1 => A(0, 1), b0 => B(0, 0), b1 => B(1, 0), c => C(0, 0));
    cel01: entity work.celula
        port map (a0 => A(0, 0), a1 => A(0, 1), b0 => B(0, 1), b1 => B(1, 1), c => C(0, 1));
    cel10: entity work.celula
        port map (a0 => A(1, 0), a1 => A(1, 1), b0 => B(0, 0), b1 => B(1, 0), c => C(1, 0));
    cel11: entity work.celula
        port map (a0 => A(1, 0), a1 => A(1, 1), b0 => B(0, 1), b1 => B(1, 1), c => C(1, 1));
end architecture;