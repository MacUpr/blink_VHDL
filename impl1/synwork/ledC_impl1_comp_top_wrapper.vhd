--
-- Synopsys
-- Vhdl wrapper for top level design, written on Tue Sep  9 10:56:12 2025
--
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity wrapper_for_blink_dois_contadores is
   port (
      clk : in std_logic;
      led : out std_logic;
      count_a : out std_logic_vector(5 downto 0);
      count_b : out std_logic_vector(5 downto 0)
   );
end wrapper_for_blink_dois_contadores;

architecture behavioral of wrapper_for_blink_dois_contadores is

component blink_dois_contadores
 port (
   clk : in std_logic;
   led : out std_logic;
   count_a : out std_logic_vector (5 downto 0);
   count_b : out std_logic_vector (5 downto 0)
 );
end component;

signal tmp_clk : std_logic;
signal tmp_led : std_logic;
signal tmp_count_a : std_logic_vector (5 downto 0);
signal tmp_count_b : std_logic_vector (5 downto 0);

begin

tmp_clk <= clk;

led <= tmp_led;

count_a <= tmp_count_a;

count_b <= tmp_count_b;



u1:   blink_dois_contadores port map (
		clk => tmp_clk,
		led => tmp_led,
		count_a => tmp_count_a,
		count_b => tmp_count_b
       );
end behavioral;
