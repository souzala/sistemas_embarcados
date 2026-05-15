library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use work.int_types_pkg.all;

entity neuronio_binario is
    port (
        valor  : in  int_array3;                               -- entradas
        peso   : in  int_array3;                               -- pesos
        bias   : in  integer range -4194304 to 4194303;        -- bias
        saida  : out std_logic_vector(1 downto 0)              -- ativação
    );
end entity;


architecture rtl of neuronio_binario is
    signal acc : integer range -2147483647 to 2147483647;
begin

    -- soma total (combinacional)
    acc <= bias +
           (valor(0) * peso(0)) +
           (valor(1) * peso(1)) +
           (valor(2) * peso(2));

    -- ativação
    saida <= "11" when acc > 500000 else "10";

end architecture;