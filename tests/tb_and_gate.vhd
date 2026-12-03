library ieee;
use ieee.std_logic_1164.all;

entity tb_and_gate is
end entity;

architecture sim of tb_and_gate is
    signal bin1, bin2 : std_logic_vector(3 downto 0) := "0000";
    signal s          : std_logic_vector(3 downto 0);
begin
    dut: entity work.and_gate
        port map (bin1 => bin1, bin2 => bin2, s => s);

    stim: process
    begin
        bin1 <= "1100";
        bin2 <= "1010";
        wait for 10 ns;

        assert s = "1000"
            report "erro: 1100 AND 1010 deveria dar 1000"
            severity error;

        report "fim dos testes";
        wait;
    end process;
end architecture;