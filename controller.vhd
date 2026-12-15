LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;

ENTITY controller IS
    PORT (
        op         : IN  STD_LOGIC_VECTOR(5 DOWNTO 0);
        funct      : IN  STD_LOGIC_VECTOR(5 DOWNTO 0);
        zero       : IN  STD_LOGIC;
        memtoreg   : OUT STD_LOGIC;
        memwrite   : OUT STD_LOGIC;
        pcsrc      : OUT STD_LOGIC;
        alusrc     : OUT STD_LOGIC;
        regdst     : OUT STD_LOGIC;
        regwrite   : OUT STD_LOGIC;
        jump       : OUT STD_LOGIC;
        alucontrol : OUT STD_LOGIC_VECTOR(3 DOWNTO 0)
    );
END controller;

ARCHITECTURE Structural OF controller IS
    SIGNAL aluop  : STD_LOGIC_VECTOR(1 DOWNTO 0);
    SIGNAL branch : STD_LOGIC;
BEGIN
    MD : ENTITY work.maindec
        PORT MAP (
            op       => op,
            memtoreg => memtoreg,
            memwrite => memwrite,
            branch   => branch,
            alusrc   => alusrc,
            regdst   => regdst,
            regwrite => regwrite,
            jump     => jump,
            aluop    => aluop
        );

    AD : ENTITY work.aludec
        PORT MAP (
            funct      => funct,
            aluop      => aluop,
            alucontrol => alucontrol
        );

    pcsrc <= branch AND zero;
END Structural;