library ieee;
use ieee.std_logic_1164.all;

entity tb_full_adder is
end entity;

architecture sim of tb_full_adder is
    signal a, b, cin       : std_logic := '0';
    signal sum, cout : std_logic;
begin
    dut: entity work.full_adder
        port map (a => a, b => b, cin => cin, sum => sum, cout => cout);

    stim: process
    begin
        a <= '0'; b <= '0'; cin <= '0'; wait for 10 ns;
        assert sum = '0' and cout = '0' report "erro: 0+0" severity error;

        a <= '0'; b <= '1'; cin <= '0'; wait for 10 ns;
        assert sum = '1' and cout = '0' report "erro: 0+1" severity error;

        a <= '1'; b <= '0'; cin <= '0'; wait for 10 ns;
        assert sum = '1' and cout = '0' report "erro: 1+0" severity error;

        a <= '1'; b <= '1'; cin <= '0'; wait for 10 ns;
        assert sum = '0' and cout = '1' report "erro: 1+1" severity error;

        a <= '0'; b <= '0'; cin <= '1'; wait for 10 ns;
        assert sum = '1' and cout = '0' report "erro: 0+0+1" severity error;

        a <= '0'; b <= '1'; cin <= '1'; wait for 10 ns;
        assert sum = '0' and cout = '1' report "erro: 0+1+1" severity error;

        a <= '1'; b <= '0'; cin <= '1'; wait for 10 ns;
        assert sum = '0' and cout = '1' report "erro: 1+0+1" severity error;

        a <= '1'; b <= '1'; cin <= '1'; wait for 10 ns;
        assert sum = '1' and cout = '1' report "erro: 1+1+1" severity error;

        report "fim dos testes";
        wait;
    end process;
end architecture;