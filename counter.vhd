library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_arith.all;
use ieee.std_logic_unsigned.all;
---------------------------------------------
entity counter is
generic (N:natural:=30);
port(
	CLK: in std_logic;
	RESET: in std_logic;
	LED: out std_logic_vector(3 downto 0)
	);
end counter;
---------------------------------------------
architecture rtl01 of counter is
signal cnt_reg: std_logic_vector(N-1 downto 0):= (others => '0');
begin
	cnt_pr:process(CLK)
	begin
		if (rising_edge(CLK)) then 
			if RESET = '1' then 
				cnt_reg <= (others => '0');
			else 
				cnt_reg <= cnt_reg + 1;
			end if;
		end if;
	end process;
	LED <= cnt_reg(N-1 downto N-4);
end architecture;
-----------------------------------------------
architecture rtl02 of counter is 
signal sum: std_logic_vector(N-1 downto 0):= (others =>'0');
signal cnt_reg: std_logic_vector(N-1 downto 0) := (others => '0');
begin 
	sum <= cnt_reg+1;
	cnt_pr:process(CLK)
	begin 
		if (rising_edge(CLK)) then 
			if RESET  = '1' then 
				cnt_reg <= (others =>'0');
			else
				cnt_reg <= sum;
			end if;
		end if;
	end process;
	LED <= cnt_reg(N-1 downto N-4);
end rtl02;

