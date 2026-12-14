LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;

ENTITY signext IS
    PORT (
        a : IN  STD_LOGIC_VECTOR(15 DOWNTO 0);
        y : OUT STD_LOGIC_VECTOR(31 DOWNTO 0)
    );
END signext;

ARCHITECTURE Behavioral OF signext IS
BEGIN
    y <= (31 DOWNTO 16 => a(15)) & a;
END Behavioral;