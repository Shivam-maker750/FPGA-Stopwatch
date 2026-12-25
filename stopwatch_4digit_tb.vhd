-- Reconstructed from the original team presentation.
-- Clock generation contribution: Shivam Garg.
-- Additional output assertions are provided for reproducibility.
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity stopwatch_tb is
end stopwatch_tb;

architecture Simulation of stopwatch_tb is
    signal clk, reset, start, stop : STD_LOGIC := '0';
    signal seg : STD_LOGIC_VECTOR(6 downto 0);
    signal an  : STD_LOGIC_VECTOR(3 downto 0);
    constant CLK_PERIOD : time := 10 ns;
begin
    uut: entity work.stopwatch
        port map (clk => clk, reset => reset, start => start,
                  stop => stop, seg => seg, an => an);

    -- 100 MHz simulation clock (5 ns low + 5 ns high).
    clock_process: process
    begin
        while true loop
            clk <= '0';
            wait for CLK_PERIOD/2;
            clk <= '1';
            wait for CLK_PERIOD/2;
        end loop;
    end process;

    stimulus_process: process
    begin
        reset <= '1';
        wait for 100 ns;
        reset <= '0';
        wait for 100 ns;
        start <= '1';
        wait for 100 ns;
        start <= '0';
        wait for 25 ms;

        stop <= '1';
        wait for 100 ns;
        stop <= '0';
        wait for 5 ms;
        start <= '1';
        wait for 100 ns;
        start <= '0';
        wait for 15 ms;

        reset <= '1';
        wait for 100 ns;
        reset <= '0';
        wait for 5 ms;
        wait;
    end process;

    -- Check the rightmost (centisecond units) digit during its scan slot.
    -- Added to the presentation's stimulus for an automated check.
    verify_process: process
        procedure check_at(t : time; expected : STD_LOGIC_VECTOR(6 downto 0);
                           label_text : string) is
        begin
            wait for t - now;
            if an /= "1110" then
                wait until an = "1110";
            end if;
            wait for 1 ns;
            assert seg = expected report "FAIL: " & label_text severity failure;
            report "PASS: " & label_text;
        end procedure;
    begin
        check_at(1 ms,   "0000001", "initial zero");
        check_at(11 ms,  "1001111", "first centisecond");
        check_at(21 ms,  "0010010", "second centisecond");
        check_at(27 ms,  "0010010", "paused count holds");
        check_at(36 ms,  "0000110", "resume reaches third centisecond");
        check_at(46 ms,  "0000001", "reset clears count");
        report "ALL CHECKS PASSED";
        wait;
    end process;
end Simulation;
