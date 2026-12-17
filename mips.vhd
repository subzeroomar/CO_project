LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;

ENTITY mips IS
    PORT (
        clk, reset : IN  STD_LOGIC;
        pc         : OUT STD_LOGIC_VECTOR(31 DOWNTO 0);
        instr      : IN  STD_LOGIC_VECTOR(31 DOWNTO 0);
        memwrite   : OUT STD_LOGIC;
        aluout     : OUT STD_LOGIC_VECTOR(31 DOWNTO 0);
        writedata  : OUT STD_LOGIC_VECTOR(31 DOWNTO 0);
        readdata   : IN  STD_LOGIC_VECTOR(31 DOWNTO 0)
    );
END mips;

ARCHITECTURE Structural OF mips IS
    COMPONENT controller IS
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
    END COMPONENT;

    COMPONENT datapath IS
        PORT (
            clk, reset : IN  STD_LOGIC;
            memtoreg   : IN  STD_LOGIC;
            pcsrc      : IN  STD_LOGIC;
            alusrc     : IN  STD_LOGIC;
            regdst     : IN  STD_LOGIC;
            regwrite   : IN  STD_LOGIC;
            jump       : IN  STD_LOGIC;
            lwr_en     : IN  STD_LOGIC;
            alucontrol : IN  STD_LOGIC_VECTOR(3 DOWNTO 0);
            instr      : IN  STD_LOGIC_VECTOR(31 DOWNTO 0);
            readdata   : IN  STD_LOGIC_VECTOR(31 DOWNTO 0);
            zero       : OUT STD_LOGIC;
            ltflag     : OUT STD_LOGIC;
            pc         : OUT STD_LOGIC_VECTOR(31 DOWNTO 0);
            aluout     : OUT STD_LOGIC_VECTOR(31 DOWNTO 0);
            writedata  : OUT STD_LOGIC_VECTOR(31 DOWNTO 0)
        );
    END COMPONENT;

    SIGNAL memtoreg, alusrc, regdst, regwrite, jump, lwr_en, pcsrc, zero, ltflag : STD_LOGIC;
    SIGNAL memwrite_i : STD_LOGIC;
    SIGNAL alucontrol : STD_LOGIC_VECTOR(3 DOWNTO 0);
BEGIN
    CTRL : controller
        PORT MAP (
            op         => instr(31 DOWNTO 26),
            funct      => instr(5 DOWNTO 0),
            zero       => zero,
            ltflag     => ltflag,
            memtoreg   => memtoreg,
            memwrite   => memwrite_i,
            pcsrc      => pcsrc,
            alusrc     => alusrc,
            regdst     => regdst,
            regwrite   => regwrite,
            jump       => jump,
            lwr_en     => lwr_en,
            alucontrol => alucontrol
        );

    DP : datapath
        PORT MAP (
            clk        => clk,
            reset      => reset,
            memtoreg   => memtoreg,
            pcsrc      => pcsrc,
            alusrc     => alusrc,
            regdst     => regdst,
            regwrite   => regwrite,
            jump       => jump,
            lwr_en     => lwr_en,
            alucontrol => alucontrol,
            instr      => instr,
            readdata   => readdata,
            zero       => zero,
            ltflag     => ltflag,
            pc         => pc,
            aluout     => aluout,
            writedata  => writedata
        );

    memwrite <= memwrite_i AND (NOT reset);
END Structural;
