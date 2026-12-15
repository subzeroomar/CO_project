LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;

ENTITY datapath IS
    PORT (
        clk, reset : IN  STD_LOGIC;
        memtoreg   : IN  STD_LOGIC;
        pcsrc      : IN  STD_LOGIC;
        alusrc     : IN  STD_LOGIC;
        regdst     : IN  STD_LOGIC;
        regwrite   : IN  STD_LOGIC;
        jump       : IN  STD_LOGIC;
        alucontrol : IN  STD_LOGIC_VECTOR(3 DOWNTO 0);
        instr      : IN  STD_LOGIC_VECTOR(31 DOWNTO 0);
        readdata   : IN  STD_LOGIC_VECTOR(31 DOWNTO 0);
        zero       : OUT STD_LOGIC;
        pc         : OUT STD_LOGIC_VECTOR(31 DOWNTO 0);
        aluout     : OUT STD_LOGIC_VECTOR(31 DOWNTO 0);
        writedata  : OUT STD_LOGIC_VECTOR(31 DOWNTO 0)
    );
END datapath;

ARCHITECTURE Structural OF datapath IS
    SIGNAL writereg       : STD_LOGIC_VECTOR(4 DOWNTO 0);
    SIGNAL pc_i           : STD_LOGIC_VECTOR(31 DOWNTO 0);
    SIGNAL pcnext         : STD_LOGIC_VECTOR(31 DOWNTO 0);
    SIGNAL pcnextbr       : STD_LOGIC_VECTOR(31 DOWNTO 0);
    SIGNAL pcplus4        : STD_LOGIC_VECTOR(31 DOWNTO 0);
    SIGNAL pcbranch       : STD_LOGIC_VECTOR(31 DOWNTO 0);
    SIGNAL pcjump         : STD_LOGIC_VECTOR(31 DOWNTO 0);
    SIGNAL signimm        : STD_LOGIC_VECTOR(31 DOWNTO 0);
    SIGNAL signimmsh      : STD_LOGIC_VECTOR(31 DOWNTO 0);
    SIGNAL srca, srcb     : STD_LOGIC_VECTOR(31 DOWNTO 0);
    SIGNAL result         : STD_LOGIC_VECTOR(31 DOWNTO 0);
    SIGNAL aluout_i       : STD_LOGIC_VECTOR(31 DOWNTO 0);
    SIGNAL writedata_i    : STD_LOGIC_VECTOR(31 DOWNTO 0);
    SIGNAL write_en_gated : STD_LOGIC;
BEGIN
     pcjump <= pcplus4(31 DOWNTO 28) & instr(25 DOWNTO 0) & "00";
     
     PC_REG_INST : ENTITY work.pc_reg
        PORT MAP (
            clk   => clk,
            reset => reset,
            d     => pcnext,
            q     => pc_i
        );

      PC_ADD4 : ENTITY work.adder
        PORT MAP (
            a => pc_i,
            b => X"00000004",
            y => pcplus4
        );
     IMM_SH : ENTITY work.sl2
        PORT MAP (
            a => signimm,
            y => signimmsh
        );

    PC_ADD_BR : ENTITY work.adder
        PORT MAP (
            a => pcplus4,
            b => signimmsh,
            y => pcbranch
        );

    PC_BR_MUX : ENTITY work.mux2
        GENERIC MAP (width => 32)
        PORT MAP (
            d0 => pcplus4,
            d1 => pcbranch,
            s  => pcsrc,
            y  => pcnextbr
        );

    PC_JMP_MUX : ENTITY work.mux2
        GENERIC MAP (width => 32)
        PORT MAP (
            d0 => pcnextbr,
            d1 => pcjump,
            s  => jump,
            y  => pcnext
        );