library ieee;
use ieee.std_logic_1164.all;

entity tb_half_adder is
end entity;

architecture sim of tb_half_adder is
    signal a, b       : std_logic := '0';
    signal sum, carry : std_logic;
begin
    dut: entity work.half_adder
        port map (a => a, b => b, sum => sum, carry => carry);

    stim: process
    begin
        a <= '0'; b <= '0'; wait for 10 ns;
        assert sum = '0' and carry = '0' report "erro: 0+0" severity error;

        a <= '0'; b <= '1'; wait for 10 ns;
        assert sum = '1' and carry = '0' report "erro: 0+1" severity error;

        a <= '1'; b <= '0'; wait for 10 ns;
        assert sum = '1' and carry = '0' report "erro: 1+0" severity error;

        a <= '1'; b <= '1'; wait for 10 ns;
        assert sum = '0' and carry = '1' report "erro: 1+1" severity error;

        report "fim dos testes";
        wait;
    end process;
end architecture;