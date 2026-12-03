library ieee;
use ieee.numeric_std.all;
use ieee.std_logic_1164.all;

entity or_gate is
    port(
        bin1, bin2: in std_logic_vector(3 downto 0);
        s: out std_logic_vector(3 downto 0)
    );
end entity;

architecture operator_or of or_gate is
begin
  s <= bin1 or bin2;
end architecture;
