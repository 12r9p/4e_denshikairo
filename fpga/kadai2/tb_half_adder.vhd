library IEEE;
use IEEE.std_logic_1164.all;

entity TB_HALF_ADDER is
end TB_HALF_ADDER;

architecture TEST of TB_HALF_ADDER is
    signal A, B : std_logic := '0';
    signal V_S, V_C : std_logic;
begin
    dut: entity work.HALF_ADDER_BEHAVIORAL(BEHAVIORAL)
        port map (A => A, B => B, V_S => V_S, V_C => V_C);

    stimulus: process
    begin
        A <= '0'; B <= '0';
        wait for 1 ns;
        assert V_S = '0' and V_C = '0'
            report "00 failed: expected V_S=0, V_C=0" severity error;
        wait for 99 ns;

        A <= '0'; B <= '1';
        wait for 1 ns;
        assert V_S = '1' and V_C = '0'
            report "01 failed: expected V_S=1, V_C=0" severity error;
        wait for 99 ns;

        A <= '1'; B <= '0';
        wait for 1 ns;
        assert V_S = '1' and V_C = '0'
            report "10 failed: expected V_S=1, V_C=0" severity error;
        wait for 99 ns;

        A <= '1'; B <= '1';
        wait for 1 ns;
        assert V_S = '0' and V_C = '1'
            report "11 failed: expected V_S=0, V_C=1" severity error;
        wait for 99 ns;

        report "All input combinations 00, 01, 10, and 11 matched expected values" severity note;
        wait;
    end process;
end TEST;
