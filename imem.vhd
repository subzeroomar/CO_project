LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;
USE IEEE.NUMERIC_STD.ALL;

ENTITY imem IS
    PORT (
        a  : IN  STD_LOGIC_VECTOR(31 DOWNTO 0);
        rd : OUT STD_LOGIC_VECTOR(31 DOWNTO 0)
    );
END imem;

ARCHITECTURE Behavioral OF imem IS
    TYPE rom_array IS ARRAY (0 TO 63) OF STD_LOGIC_VECTOR(31 DOWNTO 0);
    CONSTANT rom : rom_array := (
        0  => X"20020005", -- 00: addi $2, $0, 5
        1  => X"2003000C", -- 04: addi $3, $0, 12
        2  => X"2067FFF7", -- 08: addi $7, $3, -9
        3  => X"00E22025", -- 0C: or   $4, $7, $2
        4  => X"00642824", -- 10: and  $5, $3, $4
        5  => X"00A42820", -- 14: add  $5, $5, $4
        6  => X"10A7000A", -- 18: beq  $5, $7, end
        7  => X"0064202A", -- 1C: slt  $4, $3, $4
        8  => X"10800001", -- 20: beq  $4, $0, around
        9  => X"20050000", -- 24: addi $5, $0, 0
        10 => X"00E2202A", -- 28: slt  $4, $7, $2
        11 => X"00853820", -- 2C: add  $7, $4, $5
        12 => X"00E23822", -- 30: sub  $7, $7, $2
        13 => X"AC670044", -- 34: sw   $7, 68($3)
        14 => X"8C020050", -- 38: lw   $2, 80($0)
        15 => X"08000011", -- 3C: j    end
        16 => X"20020001", -- 40: addi $2, $0, 1
        17 => X"AC020054", -- 44: sw   $2, 84($0)
        OTHERS => X"00000000"
    );
BEGIN
    -- Word-aligned indexing: drop bottom 2 byte-offset bits
    rd <= rom(TO_INTEGER(UNSIGNED(a(7 DOWNTO 2))));
END Behavioral;
