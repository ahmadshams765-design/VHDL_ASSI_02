--library ieee;
--use ieee.std_logic_1164.all;

--entity Mux is
	--port(
	--a, b, c, d: in std_logic;
	--s: in std_logic_vector(1 downto 0);
	--z: out std_logic
	--);
--end Mux;

--architecture behaviour of Mux is
--begin 
	--z <= a when s = "00" else
	  --   b when s = "01" else
		 -- c when s = "10" else
		  --d;
--end behaviour;

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity Mux is
	port(
		a, b, c, d : in std_logic;
		s          : in std_logic_vector(1 downto 0);
		z          : out std_logic
	);
end Mux;

architecture behaviour of Mux is
	signal inputs : std_logic_vector(3 downto 0);
begin
	-- Order matches s: "00" -> a (0), "01" -> b (1), "10" -> c (2), "11" -> d (3)
	inputs <= d & c & b & a;
	z      <= inputs(to_integer(unsigned(s)));
end behaviour;
