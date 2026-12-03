library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use std.textio.all;

entity tb_mostrar is
end entity;

architecture sim of tb_mostrar is
    signal A : work.matrix_type.matrix;
    signal B : work.matrix_type.matrix;
    signal C : work.matrix_result.matrix;

    -- imprime uma matriz 2x2 de 4 bits (A ou B)
    procedure mostra_entrada(nome : string; m : work.matrix_type.matrix) is
        variable l : line;
    begin
        write(l, nome & ":"); writeline(output, l);
        for i in 0 to 1 loop
            write(l, string'("  "));
            for j in 0 to 1 loop
                write(l, integer'image(to_integer(unsigned(m(i, j)))) & "   ");
            end loop;
            writeline(output, l);
        end loop;
    end procedure;

    -- imprime a matriz de resultado 2x2 de 8 bits (C)
    procedure mostra_resultado(nome : string; m : work.matrix_result.matrix) is
        variable l : line;
    begin
        write(l, nome & ":"); writeline(output, l);
        for i in 0 to 1 loop
            write(l, string'("  "));
            for j in 0 to 1 loop
                write(l, integer'image(to_integer(unsigned(m(i, j)))) & "   ");
            end loop;
            writeline(output, l);
        end loop;
    end procedure;
begin
    dut: entity work.top
        port map (A => A, B => B, C => C);

    stim: process
    variable l : line;
    begin
        -- A = [1 2; 3 4], B = [5 6; 7 8]
        A(0,0) <= "0001"; A(0,1) <= "0010";
        A(1,0) <= "0011"; A(1,1) <= "0100";
        B(0,0) <= "0101"; B(0,1) <= "0110";
        B(1,0) <= "0111"; B(1,1) <= "1000";
        wait for 10 ns;

        write(l, string'("=== Multiplicacao de matrizes 2x2 ===")); writeline(output, l);
        mostra_entrada("A", A);
        mostra_entrada("B", B);
        mostra_resultado("C = A x B", C);
        write(l, string'("Verificacao: C(0,0) = 1*5 + 2*7 = 19")); writeline(output, l);

        wait;
    end process;
end architecture;
