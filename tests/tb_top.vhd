library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity tb_top is
end entity;

architecture sim of tb_top is
    signal A : work.matrix_type.matrix;
    signal B : work.matrix_type.matrix;
    signal C : work.matrix_result.matrix;
begin
    dut: entity work.top
        port map (A => A, B => B, C => C);

    stim: process
        procedure check(i, j : natural; expected : natural) is
        begin
            assert to_integer(unsigned(C(i, j))) = expected
                report "C(" & integer'image(i) & "," & integer'image(j) &
                       ") = " & integer'image(to_integer(unsigned(C(i, j)))) &
                       ", esperado " & integer'image(expected)
                severity error;
        end procedure;
    begin
        -- Teste 1: caso geral, sem overflow
        -- A = [1 2; 3 4], B = [5 6; 7 8]  ->  C = [19 22; 43 50]
        A(0,0) <= "0001"; A(0,1) <= "0010";
        A(1,0) <= "0011"; A(1,1) <= "0100";
        B(0,0) <= "0101"; B(0,1) <= "0110";
        B(1,0) <= "0111"; B(1,1) <= "1000";
        wait for 10 ns;
        check(0,0, 19); check(0,1, 22);
        check(1,0, 43); check(1,1, 50);

        -- Teste 2: A identidade, C deve ser igual a B
        -- A = [1 0; 0 1], B = [9 3; 4 15]  ->  C = [9 3; 4 15]
        A(0,0) <= "0001"; A(0,1) <= "0000";
        A(1,0) <= "0000"; A(1,1) <= "0001";
        B(0,0) <= "1001"; B(0,1) <= "0011";
        B(1,0) <= "0100"; B(1,1) <= "1111";
        wait for 10 ns;
        check(0,0, 9); check(0,1, 3);
        check(1,0, 4); check(1,1, 15);

        -- Teste 3: valores máximos, documenta o overflow
        -- Cada produto é 225, a soma é 450, e 450 mod 256 = 194
        A <= (others => (others => "1111"));
        B <= (others => (others => "1111"));
        wait for 10 ns;
        check(0,0, 194); check(0,1, 194);
        check(1,0, 194); check(1,1, 194);

        report "Testes finalizados";
        wait;
    end process;
end architecture;