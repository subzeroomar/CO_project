LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;

ENTITY maindec IS
    PORT (
        op       : IN  STD_LOGIC_VECTOR(5 DOWNTO 0);
        memtoreg : OUT STD_LOGIC;
        memwrite : OUT STD_LOGIC;
        branch   : OUT STD_LOGIC_VECTOR (2 DOWNTO 0);
        alusrc   : OUT STD_LOGIC;
        regdst   : OUT STD_LOGIC;
        regwrite : OUT STD_LOGIC;
        jump     : OUT STD_LOGIC;
        lwr_en   : OUT STD_LOGIC;
        aluop    : OUT STD_LOGIC_VECTOR(1 DOWNTO 0)
    );
END maindec;

ARCHITECTURE Behavioral OF maindec IS
    SIGNAL controls : STD_LOGIC_VECTOR(11 DOWNTO 0);
BEGIN
    PROCESS(op)
    BEGIN
        CASE op IS
            WHEN "000000" => controls <= "011000000010"; -- R-type
            WHEN "100011" => controls <= "010100001000"; -- lw
            WHEN "100110" => controls <= "110100001000"; -- lwr
            WHEN "101011" => controls <= "000100010000"; -- sw
            WHEN "001000" => controls <= "010100000000"; -- addi
            WHEN "000010" => controls <= "000000000100"; -- j
            WHEN "000100" => controls <= "000000100001"; -- beq
            WHEN "000101" => controls <= "000001000001"; -- blt
            WHEN "000110" => controls <= "000001100001"; -- ble
            WHEN "000111" => controls <= "000010000001"; -- bgt
            WHEN "000001" => controls <= "000010100001"; -- bge
            WHEN OTHERS   => controls <= "000000000000"; -- default
        END CASE;
    END PROCESS;

    lwr_en   <= controls(11);
    regwrite <= controls(10);
    regdst   <= controls(9);
    alusrc   <= controls(8);
    branch   <= controls(7 DOWNTO 5);
    memwrite <= controls(4);
    memtoreg <= controls(3);
    jump     <= controls(2);
    aluop    <= controls(1 DOWNTO 0);
END Behavioral;