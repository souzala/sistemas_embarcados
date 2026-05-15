library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_ARITH.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;
use IEEE.NUMERIC_STD.ALL;
use work.int_types_pkg.all;

-- Componente maior que engloba todos
entity Acelerador_inferencias is
    port (
        entrada   		: in  std_logic_vector(15 downto 0);	-- Entrada de 16 bits
		  start, reset 		: in std_logic;				-- Botões
        seg0, seg1, seg2, seg3, 
		  seg4, seg5, seg6, seg7  : out std_logic_vector(6 downto 0)	-- Saídas para os displays
    );
end Acelerador_inferencias;

architecture rtl of Acelerador_inferencias is

-- Definição dos componentes do acelerador de inferências

component convert4bits_to_interger is
	port (  bits4 : in std_logic_vector(3 downto 0);
		valor : out integer range 0 to 15);
end component;

component neuronio is
	port (  valor  : in  int_array4;
        	peso   : in  int_array4;
        	bias   : in  integer range -4194304 to 4194303;
        	saida  : out integer range -4194304 to 4194303);
end component;

component neuronio_binario is
	port (  valor  : in  int_array3;
        	peso   : in  int_array3;
        	bias   : in  integer range -4194304 to 4194303;
        	saida  : out std_logic_vector(1 downto 0));
end component;

component und3_7seg is
	port (
		num			: in std_logic_vector(1 downto 0);				-- Binário
      seg0, seg1, seg2, seg3, 
		seg4, seg5, seg6, seg7  : out std_logic_vector(6 downto 0)	-- Saídas para os displays
    	);
end component;

--component mde_acelerador is
--	port (  : in
--		: out );
--end component;

	-- Definição dos sinais
	signal E3, E2, E1, E0 	: std_logic_vector(3 downto 0);
	signal C3, C2, C1, C0 	: integer range 0 to 15;
	signal valor_c0, valor_c1: int_array4;
	signal valor_c2		: int_array3;
	signal binario		: std_logic_vector(1 downto 0); --std_logic_vector(1 downto 0);
	signal confirma : std_logic_vector(1 downto 0);

begin

	confirma <= "00";

	E3 <= entrada(15 downto 12);
	E2 <= entrada(11 downto 8);
	E1 <= entrada(7 downto 4);
	E0 <= entrada(3 downto 0);

    -- Conversores de 4 bits para inteiro
	Convert3 : convert4bits_to_interger port map (E3, C3);
	
	Convert2 : convert4bits_to_interger port map (E2, C2);

	Convert1 : convert4bits_to_interger port map (E1, C1);

	Convert0 : convert4bits_to_interger port map (E0, C0);


    -- Agrupa os valores convertidos em um vetor de inteiros
	valor_c0 <= (C3, C2, C1, C0);


    -- Neuronios da camada 0
	N0_3 : neuronio port map (
			valor => valor_c0,
			peso  => (-11, -25, -44, -40),
			bias  => (-4),
			saida => valor_c1(3));

	N0_2 : neuronio port map (
			valor => valor_c0,
			peso  => (-32, 36, -33, -43),
			bias  => (-40),
			saida => valor_c1(2));

	N0_1 : neuronio port map (
			valor => valor_c0,
			peso  => (36, 5, 35, 38), 
			bias  => (-119),
			saida => valor_c1(1));

	N0_0 : neuronio port map (
			valor => valor_c0,
			peso  => (09, -47, 14, 26),
			bias  => (102),
			saida => valor_c1(0));

    -- Neuronios da camada 1
	N1_2 : neuronio port map (
			valor => valor_c1,
			peso  => (-28, -46, 34, -15),
			bias  => (-17276),
			saida => valor_c2(2));

	N1_1 : neuronio port map (
			valor => valor_c1,
			peso  => (11, 9, -37, -46),
			bias  => (-3685),
			saida => valor_c2(1));

	N1_0 : neuronio port map (
			valor => valor_c1,
			peso  => (1, 33, 37, -25),
			bias  => (-17261),
			saida => valor_c2(0));

    -- Neuronio da camada 2
	N2_0 : neuronio_binario port map (
			valor => valor_c2,
			peso  => (225, 31, 153),
			bias  => (-2167732),
			saida => binario);


    U1 : und3_7seg port map (binario, seg0, seg1, seg2, seg3, seg4, seg5, seg6, seg7);




end rtl;
