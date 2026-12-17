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
END datapath;

ARCHITECTURE Structural OF datapath IS
    COMPONENT pc_reg IS
        GENERIC (
            width : INTEGER := 32
        );
        PORT (
            clk   : IN  STD_LOGIC;
            reset : IN  STD_LOGIC;
            d     : IN  STD_LOGIC_VECTOR(width - 1 DOWNTO 0);
            q     : OUT STD_LOGIC_VECTOR(width - 1 DOWNTO 0)
        );
    END COMPONENT;

    COMPONENT adder IS
        PORT (
            a, b : IN  STD_LOGIC_VECTOR(31 DOWNTO 0);
            y    : OUT STD_LOGIC_VECTOR(31 DOWNTO 0)
        );
    END COMPONENT;

    COMPONENT sl2 IS
        PORT (
            a : IN  STD_LOGIC_VECTOR(31 DOWNTO 0);
            y : OUT STD_LOGIC_VECTOR(31 DOWNTO 0)
        );
    END COMPONENT;

    COMPONENT signext IS
        PORT (
            a : IN  STD_LOGIC_VECTOR(15 DOWNTO 0);
            y : OUT STD_LOGIC_VECTOR(31 DOWNTO 0)
        );
    END COMPONENT;

    COMPONENT mux2 IS
        GENERIC (
            width : INTEGER := 32
        );
        PORT (
            d0, d1 : IN  STD_LOGIC_VECTOR(width - 1 DOWNTO 0);
            s      : IN  STD_LOGIC;
            y      : OUT STD_LOGIC_VECTOR(width - 1 DOWNTO 0)
        );
    END COMPONENT;

    COMPONENT regfile IS
        PORT (
            read_sel1, read_sel2, write_sel : IN  STD_LOGIC_VECTOR(4 DOWNTO 0);
            write_data                      : IN  STD_LOGIC_VECTOR(31 DOWNTO 0);
            write_ena                       : IN  STD_LOGIC;
            clk                             : IN  STD_LOGIC;
            data1, data2                    : OUT STD_LOGIC_VECTOR(31 DOWNTO 0)
        );
    END COMPONENT;

    COMPONENT alu32 IS
        PORT (
            data1, data2 : IN  STD_LOGIC_VECTOR(31 DOWNTO 0);
            aluop        : IN  STD_LOGIC_VECTOR(3 DOWNTO 0);
            zflag        : OUT STD_LOGIC;
            ltflag       : OUT STD_LOGIC;
            dataout      : OUT STD_LOGIC_VECTOR(31 DOWNTO 0)
        );
    END COMPONENT;

    COMPONENT lwr_merge IS
        PORT (
            mem_word : IN  STD_LOGIC_VECTOR(31 DOWNTO 0);
            rt_word  : IN  STD_LOGIC_VECTOR(31 DOWNTO 0);
            byte_off : IN  STD_LOGIC_VECTOR(1 DOWNTO 0);
            y        : OUT STD_LOGIC_VECTOR(31 DOWNTO 0)
        );
    END COMPONENT;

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
    SIGNAL lwr_data       : STD_LOGIC_VECTOR(31 DOWNTO 0);
    SIGNAL mem_wb_data    : STD_LOGIC_VECTOR(31 DOWNTO 0);
    SIGNAL write_en_gated : STD_LOGIC;
BEGIN
    pcjump <= pcplus4(31 DOWNTO 28) & instr(25 DOWNTO 0) & "00";

    PC_REG_INST : pc_reg
        PORT MAP (
            clk   => clk,
            reset => reset,
            d     => pcnext,
            q     => pc_i
        );

    PC_ADD4 : adder
        PORT MAP (
            a => pc_i,
            b => X"00000004",
            y => pcplus4
        );

    IMM_SH : sl2
        PORT MAP (
            a => signimm,
            y => signimmsh
        );

    PC_ADD_BR : adder
        PORT MAP (
            a => pcplus4,
            b => signimmsh,
            y => pcbranch
        );

    PC_BR_MUX : mux2
        GENERIC MAP (width => 32)
        PORT MAP (
            d0 => pcplus4,
            d1 => pcbranch,
            s  => pcsrc,
            y  => pcnextbr
        );

    PC_JMP_MUX : mux2
        GENERIC MAP (width => 32)
        PORT MAP (
            d0 => pcnextbr,
            d1 => pcjump,
            s  => jump,
            y  => pcnext
        );

    write_en_gated <= regwrite AND (NOT reset);

    SIGN_EXT : signext
        PORT MAP (
            a => instr(15 DOWNTO 0),
            y => signimm
        );

    WR_REG_MUX : mux2
        GENERIC MAP (width => 5)
        PORT MAP (
            d0 => instr(20 DOWNTO 16), -- rt
            d1 => instr(15 DOWNTO 11), -- rd
            s  => regdst,
            y  => writereg
        );

    RF_INST : regfile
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

    ALUSRC_MUX : mux2
        GENERIC MAP (width => 32)
        PORT MAP (
            d0 => writedata_i,
            d1 => signimm,
            s  => alusrc,
            y  => srcb
        );

    ALU_INST : alu32
        PORT MAP (
            data1   => srca,
            data2   => srcb,
            aluop   => alucontrol,
            zflag   => zero,
            ltflag  => ltflag,
            dataout => aluout_i
        );

    LWR_UNIT : lwr_merge
        PORT MAP (
            mem_word => readdata,
            rt_word  => writedata_i,
            byte_off => aluout_i(1 DOWNTO 0),
            y        => lwr_data
        );

    LWR_MUX : mux2
        GENERIC MAP (width => 32)
        PORT MAP (
            d0 => readdata,
            d1 => lwr_data,
            s  => lwr_en,
            y  => mem_wb_data
        );

    RES_MUX : mux2
        GENERIC MAP (width => 32)
        PORT MAP (
            d0 => aluout_i,
            d1 => mem_wb_data,
            s  => memtoreg,
            y  => result
        );

    pc        <= pc_i;
    aluout    <= aluout_i;
    writedata <= writedata_i;
END Structural;