library ieee;
use ieee.numeric_std.all;
use ieee.std_logic_1164.all;

entity full_adder is
    port(
        a, b, cin: in std_logic;
        sum, cout: out std_logic
    );
end entity;

architecture arch_full_adder of full_adder is
    signal s1, c1, c2 : std_logic;
begin
    half1: entity work.half_adder
        port map (
            a => a,
            b => b,
            sum => s1,
            carry => c1
        );

    half2: entity work.half_adder
        port map (
            a => s1,
            b => cin,
            sum => sum,
            carry => c2
        );
    
    cout <= c1 or c2;
end arch_full_adder; 