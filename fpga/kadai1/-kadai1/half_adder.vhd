library IEEE;
use IEEE.std_logic_1164.all;

entity HALF_ADDER is

port(
    A,B 	:in 	std_logic;
	 V_S,V_C	:out	std_logic
);
end HALF_ADDER;

architecture DATALOW of HALF_ADDER is
    signal C,D: std_logic;

begin
    C <= A or B;
    D <= A nand B;
    V_C <= not D;
    V_S <= C and D;
end DATALOW;