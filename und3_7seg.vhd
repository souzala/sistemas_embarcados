library ieee;
use ieee.std_logic_1164.all;

entity und3_7seg is
    port (
        num   : in  std_logic_vector(1 downto 0);
        seg0  : out std_logic_vector(6 downto 0);
	seg1  : out std_logic_vector(6 downto 0);
	seg2  : out std_logic_vector(6 downto 0);
	seg3  : out std_logic_vector(6 downto 0);
	seg4  : out std_logic_vector(6 downto 0);
	seg5  : out std_logic_vector(6 downto 0);
	seg6  : out std_logic_vector(6 downto 0);
	seg7  : out std_logic_vector(6 downto 0));
		  
end und3_7seg;

-- g f e d c b a

architecture comportamento of und3_7seg is

signal c : std_logic_vector(6 downto 0) := "1000110";
signal l : std_logic_vector(6 downto 0) := "1000111";
signal a : std_logic_vector(6 downto 0) := "0001000";
signal s : std_logic_vector(6 downto 0) := "0010010";
signal e : std_logic_vector(6 downto 0) := "0000110";
signal zero : std_logic_vector(6 downto 0) := "1000000";
signal um : std_logic_vector(6 downto 0) := "1111001";
signal apagado : std_logic_vector(6 downto 0) := "1111111";

begin
    process(num)
    begin
        case num is
            when "10" => 
		seg0 <= c; 
		seg1 <= l; 
		seg2 <= a; 
		seg3 <= s; 
		seg4 <= s; 
		seg5 <= e; 
		seg6 <= apagado; 
		seg7 <= zero; 
            when "11" => 
		seg0 <= c; 
		seg1 <= l; 
		seg2 <= a; 
		seg3 <= s; 
		seg4 <= s; 
		seg5 <= e; 
		seg6 <= apagado;
		seg7 <= um; 
            when others => 
		seg0 <= apagado; 
		seg1 <= apagado; 
		seg2 <= apagado; 
		seg3 <= apagado; 
		seg4 <= apagado; 
		seg5 <= apagado; 
		seg6 <= apagado;
		seg7 <= apagado; 	
        end case;
    end process;
end comportamento;
