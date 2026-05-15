library ieee;
use ieee.std_logic_1164.all;

package int_types_pkg is
    type int_array3 is array(2 downto 0)
        of integer range -4194304 to 4194303;
	 type int_array4 is array(3 downto 0) 
		  of integer range -4194304 to 4194303;
end package int_types_pkg;

package body int_types_pkg is
    -- vazio porque não há funções/procedures
end package body int_types_pkg;
