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
        aluop    : OUT STD_LOGIC_VECTOR(1 DOWNTO 0)
    );
END maindec;

ARCHITECTURE Behavioral OF maindec IS
    SIGNAL controls : STD_LOGIC_VECTOR(10 DOWNTO 0);
BEGIN
    PROCESS(op)
    BEGIN
        CASE op IS
            WHEN "000000" => controls <= "11000000010"; -- R-type
            WHEN "100011" => controls <= "10100001000"; -- lw
            WHEN "100110" => controls <= "10100001000"; -- lwr (I-type)
            WHEN "101011" => controls <= "00100010000"; -- sw
            WHEN "001000" => controls <= "10100000000"; -- addi
            WHEN "000010" => controls <= "00000000100"; -- j
            WHEN "000100" => controls <= "00000100001"; -- beq  
            WHEN "000101" => controls <= "00001000001"; -- blt  
            WHEN "000110" => controls <= "00001100001"; -- ble  
            WHEN "000111" => controls <= "00010000001"; -- bgt  
            WHEN "000001" => controls <= "00010100001"; -- bge
            WHEN OTHERS   => controls <= "00000000000"; -- default
        END CASE;
    END PROCESS;

    regwrite <= controls(10);
    regdst   <= controls(9);
    alusrc   <= controls(8);
    branch   <= controls(7 DOWNTO 5);
    memwrite <= controls(4);
    memtoreg <= controls(3);
    jump     <= controls(2);
    aluop    <= controls(1 DOWNTO 0);
END Behavioral;