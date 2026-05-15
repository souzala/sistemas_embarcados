library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity convert4bits_to_interger is
    port (
        bits4 : in  std_logic_vector(3 downto 0);
        valor : out integer range 0 to 15
    );
end entity;

architecture rtl of convert4bits_to_interger is
begin
    -- Conversão direta combinacional
    valor <= to_integer(unsigned(bits4));
end architecture;
