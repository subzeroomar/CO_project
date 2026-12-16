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
        ltflag     : OUT STD_LOGIC;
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

            write_en_gated <= regwrite AND (NOT reset);

    SIGN_EXT : ENTITY work.signext
        PORT MAP (
            a => instr(15 DOWNTO 0),
            y => signimm
        );

    WR_REG_MUX : ENTITY work.mux2
        GENERIC MAP (width => 5)
        PORT MAP (
            d0 => instr(20 DOWNTO 16), -- rt
            d1 => instr(15 DOWNTO 11), -- rd
            s  => regdst,
            y  => writereg
        );

    RF_INST : ENTITY work.regfile
        PORT MAP (
            read_sel1  => instr(25 DOWNTO 21),
            read_sel2  => instr(20 DOWNTO 16),
            write_sel  => writereg,
            write_data => result,
            write_ena  => write_en_gated,
            clk        => clk,
            data1      => srca,
            data2      => writedata_i
        );

    ALUSRC_MUX : ENTITY work.mux2
        GENERIC MAP (width => 32)
        PORT MAP (
            d0 => writedata_i,
            d1 => signimm,
            s  => alusrc,
            y  => srcb
        );

    ALU_INST : ENTITY work.alu32
        PORT MAP (
            data1   => srca,
            data2   => srcb,
            aluop   => alucontrol,
            zflag   => zero,
            ltflag  => ltflag,
            dataout => aluout_i
        );

    RES_MUX : ENTITY work.mux2
        GENERIC MAP (width => 32)
        PORT MAP (
            d0 => aluout_i,
            d1 => readdata,
            s  => memtoreg,
            y  => result
        );

    pc        <= pc_i;
    aluout    <= aluout_i;
    writedata <= writedata_i;
END Structural;