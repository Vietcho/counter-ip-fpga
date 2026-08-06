library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_arith.all;
use ieee.std_logic_unsigned.all;
----------------------------------------------------------
entity counter_test is
end entity;
----------------------------------------------------------
architecture beha of counter_test is
signal CLK, RESET : std_logic;
signal LED: std_logic_vector(3 downto 0);
-------------------------------------------------------------
component counter is
generic (N:natural:=30);
	 port (
        CLK   : in  std_logic;
        RESET : in  std_logic;
        LED   : out std_logic_vector(3 downto 0)
    );
end component;
------------------------------------------------------------
begin 
	create_clock: process
	begin 
		CLK <= '0'; wait for 2.5 ns;
		CLK <= '1'; wait for 2.5 ns;
	end process;
	create_reset: process
	begin 
		RESET <= '1'; wait for 10 ns;
		RESET <= '0'; wait;
	end process;
	DUT_counter: counter
		generic map (30)
		port map(
		CLK => CLK,
		RESET => RESET,
		LED => LED);
end architecture;
		