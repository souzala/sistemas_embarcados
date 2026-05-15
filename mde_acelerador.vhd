library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity mde_acelerador is
	port (
		ck, reset, start  : in std_logic;
				q : out std_logic_vector(1 downto 0)
	);
end mde_acelerador;

architecture rtl of mde_acelerador is
	type st is (Esperando, Calculando, Resultado);
	signal estado : st;

begin

   process (ck, reset)
   begin
      if reset = '1' then
	estado <= Esperando;
      elsif (ck'event and ck='1') then
	case estado is
	   when Esperando =>
	   if start = '1' then estado <= Calculando;
	      else 	       estado <= Esperando;
              end if;

	   --when Calculando =>
	      --if

	   when Resultado =>
	      estado <= Esperando;

        end case;
      end if;
   end process;

with estado select
    q <= "00" when Esperando,
         "01" when Calculando,
         "10" when Resultado,
         "11" when others;

end rtl;