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
    SIGNAL memtoreg, alusrc, regdst, regwrite, jump, pcsrc, zero, ltflag : STD_LOGIC;
    SIGNAL memwrite_i : STD_LOGIC;
    SIGNAL alucontrol : STD_LOGIC_VECTOR(3 DOWNTO 0);
BEGIN
    CTRL : ENTITY work.controller
        PORT MAP (
            op         => instr(31 DOWNTO 26),
            funct      => instr(5 DOWNTO 0),
            zero       => zero,
            ltflag  => ltflag,
            memtoreg   => memtoreg,
            memwrite   => memwrite_i,
            pcsrc      => pcsrc,
            alusrc     => alusrc,
            regdst     => regdst,
            regwrite   => regwrite,
            jump       => jump,
            alucontrol => alucontrol
        );

    DP : ENTITY work.datapath
        PORT MAP (
            clk        => clk,
            reset      => reset,
            memtoreg   => memtoreg,
            pcsrc      => pcsrc,
            alusrc     => alusrc,
            regdst     => regdst,
            regwrite   => regwrite,
            jump       => jump,
            alucontrol => alucontrol,
            instr      => instr,
            readdata   => readdata,
            zero       => zero,
            ltflag  => ltflag,
            pc         => pc,
            aluout     => aluout,
            writedata  => writedata
        );

    memwrite <= memwrite_i AND (NOT reset);
END Structural;
