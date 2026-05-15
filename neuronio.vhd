library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use work.int_types_pkg.all;

entity neuronio is
    port (
        valor  : in  int_array4;
        peso   : in  int_array4;
        bias   : in  integer range -4194304 to 4194303;
        saida  : out integer range -4194304 to 4194303
    );
end entity;

architecture MAC of neuronio is
    signal acc : integer range -4194304 to 4194303;
begin

    acc <= bias +
           (valor(0) * peso(0)) +
           (valor(1) * peso(1)) +
           (valor(2) * peso(2)) +
           (valor(3) * peso(3));

    saida <= acc;

end architecture;