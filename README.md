# Multiplicador de matrizes escalável

**Título:** Multiplicador de matrizes escalável

## Integrantes

- Gabriel Rodrigues da Silva
- Virgínia Aguiar dos Santos
- Isabela Gugel Benevides
- Nathalia Leandro Ferreira
- Miguel da Silva Pereira

## Objetivos

Implementar em VHDL um circuito que multiplica duas matrizes 2x2 de números inteiros sem sinal de 4 bits, construindo o circuito aos poucos a partir de blocos simples: somadores e multiplicador.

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

Arquivos:

```
src/      código VHDL (top.vhd, adders/, matrix/)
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

Para rodar os testes é necessário que tenha instalado em sua máquina o GHD. Na raiz do projeto, rode o seguinte código:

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
1. SIMPLICIO JUNIOR, Marcos Antonio. **PCS3115 - Sistemas Digitais I - VHDL (2) - Estrutura e Sintaxe**. São Paulo: Universidade de São Paulo (USP), [s.d.]. 1 vídeo (27 min 37 s). Disponível em: . Acesso em:https://eaulas.usp.br/portal/video?idItem=24634 12 nov. 2026.

Para a construção deste trabalho foi utilizado ferramentas de Inteligência Artificial para auxiliar na construção de partes do código e para gerar os testes.