-- SPDX-License-Identifier: GPL-3.0-or-later
-- FES: written for fes-system in place of upstream's spram.vhd, which carries
-- no licence. One-port RAM with upstream's entity: reads are registered and a
-- write reads back the new data.
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity spram is
	generic (
		widthad_a : natural;
		width_a   : natural := 8
	);
	port (
		address : in  std_logic_vector(widthad_a-1 downto 0);
		clock   : in  std_logic;
		data    : in  std_logic_vector(width_a-1 downto 0);
		wren    : in  std_logic;
		q       : out std_logic_vector(width_a-1 downto 0)
	);
end entity;

architecture rtl of spram is
	type memory_t is array (0 to 2**widthad_a-1) of std_logic_vector(width_a-1 downto 0);
	signal memory : memory_t := (others => (others => '0'));
begin
	process (clock)
	begin
		if rising_edge(clock) then
			if wren = '1' then
				memory(to_integer(unsigned(address))) <= data;
				q <= data;
			else
				q <= memory(to_integer(unsigned(address)));
			end if;
		end if;
	end process;
end architecture;
