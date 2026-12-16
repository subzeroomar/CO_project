Library IEEE;
USE IEEE.STD_LOGIC_1164.ALL;

entity pc_reg is
    generic (
        witdh : INTEGER := 32
    );
    port (
        clk   : in std_logic;
        reset : in std_logic;
        d : in std_logic_vector (width - 1 downto 0);
        q : out std_logic_vector (width - 1 downto 0)
    );
end entity;

ARCHITECTURE behavioral OF pc_reg IS
BEGIN
    PROCESS(clk, reset)
    BEGIN
        IF reset = '1' THEN
            q <= (OTHERS => '0');
        ELSIF rising_edge(clk) THEN
            q <= d;
        END IF;
    END PROCESS;
END behavioral;