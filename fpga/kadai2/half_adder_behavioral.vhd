library IEEE;
use IEEE.std_logic_1164.all;

entity HALF_ADDER_BEHAVIORAL is
    port (
        A, B : in std_logic;
        V_S, V_C : out std_logic
    );
end HALF_ADDER_BEHAVIORAL;

architecture BEHAVIORAL of HALF_ADDER_BEHAVIORAL is
begin
    process(A, B)
    begin
        if A = '0' and B = '0' then
            -- 真理値表の00の行: 和と桁上がりはともに0
            V_S <= '0';
            V_C <= '0';
        elsif A = '0' and B = '1' then
            -- 真理値表の01の行: 和は1、桁上がりは0
            V_S <= '1';
            V_C <= '0';
        elsif A = '1' and B = '0' then
            -- 真理値表の10の行: 和は1、桁上がりは0
            V_S <= '1';
            V_C <= '0';
        else
            -- 上記以外の11の行: 和は0、桁上がりは1
            V_S <= '0';
            V_C <= '1';
        end if;
    end process;
end BEHAVIORAL;
