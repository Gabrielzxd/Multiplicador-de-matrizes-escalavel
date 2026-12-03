# Multiplicador de matrizes escalável

**Título:** Multiplicador de matrizes escalável

## Integrantes

- Gabriel Rodrigues da Silva
- Virgínia Aguiar dos Santos
- Isabela Gugel Benevides
- Nathalia Leandro Ferreira
- Miguel da Silva Pereira

## Objetivos

Implementar em VHDL um circuito que multiplica duas matrizes 2x2 de números inteiros sem sinal de 4 bits, construindo o circuito aos poucos a partir de blocos simples: portas lógicas, somadores e multiplicador.

## Descrição

O circuito calcula C = A x B. Cada elemento de C é a soma de dois produtos:

```
C(i,j) = A(i,0) * B(0,j) + A(i,1) * B(1,j)
```

Os elementos de A e B têm 4 bits (0 a 15) e os de C têm 8 bits. O circuito é combinacional (não usa clock).

Os módulos são montados em camadas, cada um usando o anterior:

- `half_adder`: soma de 2 bits.
- `full_adder`: soma de 3 bits, feito com 2 half adders.
- `ripple_add8`: somador de 8 bits, feito com 8 full adders em cadeia.
- `partial_bits_multiplier`: multiplicador 4x4, feito com produtos parciais somados por 3 `ripple_add8`.
- `celula`: 2 multiplicadores + 1 somador. Calcula um elemento de C.
- `top`: 4 células, uma para cada elemento de C.

As portas `and_gate`, `or_gate` e `xor_gate` (vetores de 4 bits) também estão no projeto, com testbench próprio.

Arquivos:

```
src/      código VHDL (top.vhd, gates/, adders/, matrix/)
tests/    testbenches
run_tests.ps1   compila e roda todos os testes com GHDL
images/   contém as imagens em .svg que pode ser visualizado no navegador
```

## Materiais utilizados

- VHDL
- GHDL
- PowerShell
- Visual Studio Code

## Resultados

Para rodar os testes, na raiz do projeto:

```
.\run_tests.ps1
```

Todos os testbenches passaram. Exemplo do circuito completo:

```
A = [1 2]    B = [5 6]    C = [19 22]
    [3 4]        [7 8]        [43 50]
```

Limitação: o resultado tem 8 bits, então valores acima de 255 são cortados. O maior valor possível seria 15*15 + 15*15 = 450, que o circuito devolve como 194 (450 mod 256). Esse caso está no `tb_top`. Além disso, não tratamos entradas negativas.

## Bibliografia
