LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;

-- Little-Endian Load Word Right (LWR) byte-merge unit
ENTITY lwr_merge IS
    PORT (
        mem_word : IN  STD_LOGIC_VECTOR(31 DOWNTO 0);
        rt_word  : IN  STD_LOGIC_VECTOR(31 DOWNTO 0);
        byte_off : IN  STD_LOGIC_VECTOR(1 DOWNTO 0);
        y        : OUT STD_LOGIC_VECTOR(31 DOWNTO 0)
    );
END lwr_merge;

ARCHITECTURE Behavioral OF lwr_merge IS
BEGIN
    WITH byte_off SELECT
    y <= mem_word                                         WHEN "00", -- aligned: M3 M2 M1 M0
         rt_word(31 DOWNTO 24) & mem_word(31 DOWNTO 8)    WHEN "01", -- R3 M3 M2 M1
         rt_word(31 DOWNTO 16) & mem_word(31 DOWNTO 16)   WHEN "10", -- R3 R2 M3 M2
         rt_word(31 DOWNTO 8)  & mem_word(31 DOWNTO 24)   WHEN "11", -- R3 R2 R1 M3
         mem_word                                         WHEN OTHERS;
END Behavioral;
