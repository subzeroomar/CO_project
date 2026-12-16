LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;
USE IEEE.NUMERIC_STD.ALL;

ENTITY dmem IS
    PORT (
        clk : IN  STD_LOGIC;
        we  : IN  STD_LOGIC;
        a   : IN  STD_LOGIC_VECTOR(31 DOWNTO 0);
        wd  : IN  STD_LOGIC_VECTOR(31 DOWNTO 0);
        rd  : OUT STD_LOGIC_VECTOR(31 DOWNTO 0)
    );
END dmem;

ARCHITECTURE Behavioral OF dmem IS
    TYPE ram_array IS ARRAY (0 TO 63) OF STD_LOGIC_VECTOR(31 DOWNTO 0);
    SIGNAL ram : ram_array := (OTHERS => (OTHERS => '0'));
BEGIN
    PROCESS(clk)
    BEGIN
        IF rising_edge(clk) THEN
            IF we = '1' THEN
                ram(TO_INTEGER(UNSIGNED(a(7 DOWNTO 2)))) <= wd;
            END IF;
        END IF;
    END PROCESS;

    rd <= ram(TO_INTEGER(UNSIGNED(a(7 DOWNTO 2))));
END Behavioral;
