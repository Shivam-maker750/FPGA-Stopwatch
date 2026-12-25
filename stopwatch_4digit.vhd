-- Four-digit FPGA stopwatch: coursework team design, reconstructed from
-- the original presentation. Omitted declarations/closing statements restored.
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity stopwatch is
    Port (
        clk, reset, start, stop : in STD_LOGIC;
        seg : out STD_LOGIC_VECTOR(6 downto 0);
        an  : out STD_LOGIC_VECTOR(3 downto 0)
    );
end stopwatch;

architecture Behavioral of stopwatch is
    constant CLK_FREQ  : integer := 100000000;
    constant TICK_FREQ : integer := 100;
    signal tick_count : integer range 0 to CLK_FREQ/TICK_FREQ - 1 := 0;
    signal scan_count : integer range 0 to 24999 := 0;
    signal running : STD_LOGIC := '0';
    signal stopwatch_count : integer range 0 to 9999 := 0;
    signal digit_select : integer range 0 to 3 := 0;
    signal digit0, digit1, digit2, digit3 : integer range 0 to 9;

begin
    -- Stopwatch control and 100 Hz tick.
    process(clk) begin
        if rising_edge(clk) then
            if reset = '1' then
                stopwatch_count <= 0;
                tick_count <= 0;
                running <= '0';
            else
                if start = '1' then running <= '1'; end if;
                if stop  = '1' then running <= '0'; end if;

                if running = '1' then
                    if tick_count = CLK_FREQ/TICK_FREQ - 1 then
                        tick_count <= 0;
                        if stopwatch_count = 9999 then
                            stopwatch_count <= 0;
                        else
                            stopwatch_count <= stopwatch_count + 1;
                        end if;
                    else
                        tick_count <= tick_count + 1;
                    end if;
                end if;
            end if;
        end if;
    end process;

    -- Display scan: one digit slot every 250 us.
    process(clk) begin
        if rising_edge(clk) then
            if reset = '1' then
                scan_count <= 0;
                digit_select <= 0;
            else
                if scan_count = 24999 then
                    scan_count <= 0;
                    if digit_select = 3 then
                        digit_select <= 0;
                    else
                        digit_select <= digit_select + 1;
                    end if;
                else
                    scan_count <= scan_count + 1;
                end if;
            end if;
        end if;
    end process;

    -- Convert stopwatch count into four decimal digits.
    digit0 <= stopwatch_count mod 10;
    digit1 <= (stopwatch_count / 10) mod 10;
    digit2 <= (stopwatch_count / 100) mod 10;
    digit3 <= (stopwatch_count / 1000) mod 10;

    -- Seven-segment display output (active low).
    process(digit_select, digit0, digit1, digit2, digit3)
        variable current_digit : integer range 0 to 9;
    begin
        case digit_select is
            when 0 => current_digit := digit0; an <= "1110";
            when 1 => current_digit := digit1; an <= "1101";
            when 2 => current_digit := digit2; an <= "1011";
            when 3 => current_digit := digit3; an <= "0111";
            when others => current_digit := 0; an <= "1111";
        end case;

        case current_digit is
            when 0 => seg <= "0000001";
            when 1 => seg <= "1001111";
            when 2 => seg <= "0010010";
            when 3 => seg <= "0000110";
            when 4 => seg <= "1001100";
            when 5 => seg <= "0100100";
            when 6 => seg <= "0100000";
            when 7 => seg <= "0001111";
            when 8 => seg <= "0000000";
            when 9 => seg <= "0000100";
            when others => seg <= "1111111";
        end case;
    end process;
end Behavioral;
