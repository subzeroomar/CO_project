LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;

ENTITY controller IS
    PORT (
        op         : IN  STD_LOGIC_VECTOR(5 DOWNTO 0);
        funct      : IN  STD_LOGIC_VECTOR(5 DOWNTO 0);
        zero       : IN  STD_LOGIC;
        ltflag     : IN  STD_LOGIC;
        memtoreg   : OUT STD_LOGIC;
        memwrite   : OUT STD_LOGIC;
        pcsrc      : OUT STD_LOGIC;
        alusrc     : OUT STD_LOGIC;
        regdst     : OUT STD_LOGIC;
        regwrite   : OUT STD_LOGIC;
        jump       : OUT STD_LOGIC;
        lwr_en     : OUT STD_LOGIC;
        alucontrol : OUT STD_LOGIC_VECTOR(3 DOWNTO 0)
    );
END controller;

ARCHITECTURE Structural OF controller IS
    COMPONENT maindec IS
        PORT (
            op       : IN  STD_LOGIC_VECTOR(5 DOWNTO 0);
            memtoreg : OUT STD_LOGIC;
            memwrite : OUT STD_LOGIC;
            branch   : OUT STD_LOGIC_VECTOR(2 DOWNTO 0);
            alusrc   : OUT STD_LOGIC;
            regdst   : OUT STD_LOGIC;
            regwrite : OUT STD_LOGIC;
            jump     : OUT STD_LOGIC;
            lwr_en   : OUT STD_LOGIC;
            aluop    : OUT STD_LOGIC_VECTOR(1 DOWNTO 0)
        );
    END COMPONENT;

    COMPONENT aludec IS
        PORT (
            funct      : IN  STD_LOGIC_VECTOR(5 DOWNTO 0);
            aluop      : IN  STD_LOGIC_VECTOR(1 DOWNTO 0);
            alucontrol : OUT STD_LOGIC_VECTOR(3 DOWNTO 0)
        );
    END COMPONENT;

    SIGNAL aluop  : STD_LOGIC_VECTOR(1 DOWNTO 0);
    SIGNAL branch : STD_LOGIC_VECTOR(2 DOWNTO 0);
BEGIN
    MD : maindec
        PORT MAP (
            op       => op,
            memtoreg => memtoreg,
            memwrite => memwrite,
            branch   => branch,
            alusrc   => alusrc,
            regdst   => regdst,
            regwrite => regwrite,
            jump     => jump,
            lwr_en   => lwr_en,
            aluop    => aluop
        );

    AD : aludec
        PORT MAP (
            funct      => funct,
            aluop      => aluop,
            alucontrol => alucontrol
        );

    WITH branch SELECT
    pcsrc <= zero                          WHEN "001", -- beq (rs == rt)
             ltflag                        WHEN "010", -- blt (rs < rt)
             (ltflag OR zero)              WHEN "011", -- ble (rs <= rt)
             ((NOT ltflag) AND (NOT zero)) WHEN "100", -- bgt (rs > rt)
             (NOT ltflag)                  WHEN "101", -- bge (rs >= rt)
             '0'                           WHEN OTHERS;
END Structural;