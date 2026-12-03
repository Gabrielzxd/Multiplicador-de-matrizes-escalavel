library ieee;
use ieee.std_logic_1164.all;

package matrix_type is
    subtype cell is std_logic_vector(3 downto 0);
    type matrix is array (0 to 1, 0 to 1) of cell;
end package;

library ieee;
use ieee.std_logic_1164.all;

package matrix_result is
    subtype cell is std_logic_vector(7 downto 0);
    type matrix is array (0 to 1, 0 to 1) of cell;
end package;