library ieee;
use ieee.numeric_std.all;
use ieee.std_logic_1164.all;

entity half_adder is
    port(
        a, b: in std_logic;
        sum, carry: out std_logic
    );
end entity;

architecture arch_half_adder of half_adder is
    begin
        sum <= a xor b;
        carry <= a and b;
end architecture;