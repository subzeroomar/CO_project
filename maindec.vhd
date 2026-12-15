LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;

ENTITY maindec IS
    PORT (
        op       : IN  STD_LOGIC_VECTOR(5 DOWNTO 0);
        memtoreg : OUT STD_LOGIC;
        memwrite : OUT STD_LOGIC;
        branch   : OUT STD_LOGIC;
        alusrc   : OUT STD_LOGIC;
        regdst   : OUT STD_LOGIC;
        regwrite : OUT STD_LOGIC;
        jump     : OUT STD_LOGIC;
        aluop    : OUT STD_LOGIC_VECTOR(1 DOWNTO 0)
    );
END maindec;

ARCHITECTURE Behavioral OF maindec IS
    SIGNAL controls : STD_LOGIC_VECTOR(8 DOWNTO 0);
BEGIN
    PROCESS(op)
    BEGIN
        CASE op IS
            WHEN "000000" => controls <= "110000010"; -- R-type
            WHEN "100011" => controls <= "101001000"; -- lw
            WHEN "101011" => controls <= "001010000"; -- sw
            WHEN "000100" => controls <= "000100001"; -- beq
            WHEN "001000" => controls <= "101000000"; -- addi
            WHEN "000010" => controls <= "000000100"; -- j
            WHEN OTHERS   => controls <= "000000000"; -- default
        END CASE;
    END PROCESS;

    regwrite <= controls(8);
    regdst   <= controls(7);
    alusrc   <= controls(6);
    branch   <= controls(5);
    memwrite <= controls(4);
    memtoreg <= controls(3);
    jump     <= controls(2);
    aluop    <= controls(1 DOWNTO 0);
END Behavioral;