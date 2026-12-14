LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;

ENTITY pc_reg IS
    PORT(
        clk : IN STD_LOGIC;
        reset : IN STD_LOGIC;
        d : IN STD_LOGIC_VECTOR(31 DOWNTO 0);
        q : OUT STD_LOGIC_VECTOR(31 DOWNTO 0)
    );
END pc_reg;

ARCHITECTURE Behavioral OF pc_reg IS
BEGIN 
    PROCESS(clk, reset)
    BEGIN
        IF reset = '1' THEN 
            q <= (OTHERS => '0');
        ELSEIF rising_edge(clk) THEN 
            q <= d;
        ENDIF;
    END PROCESS;
END Behavioral;