LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;
USE IEEE.NUMERIC_STD.ALL;

ENTITY tb_lwr IS
END tb_lwr;

ARCHITECTURE sim OF tb_lwr IS
    COMPONENT mips IS
        PORT (
            clk, reset : IN  STD_LOGIC;
            pc         : OUT STD_LOGIC_VECTOR(31 DOWNTO 0);
            instr      : IN  STD_LOGIC_VECTOR(31 DOWNTO 0);
            memwrite   : OUT STD_LOGIC;
            aluout     : OUT STD_LOGIC_VECTOR(31 DOWNTO 0);
            writedata  : OUT STD_LOGIC_VECTOR(31 DOWNTO 0);
            readdata   : IN  STD_LOGIC_VECTOR(31 DOWNTO 0)
        );
    END COMPONENT;

    COMPONENT dmem IS
        PORT (
            clk : IN  STD_LOGIC;
            we  : IN  STD_LOGIC;
            a   : IN  STD_LOGIC_VECTOR(31 DOWNTO 0);
            wd  : IN  STD_LOGIC_VECTOR(31 DOWNTO 0);
            rd  : OUT STD_LOGIC_VECTOR(31 DOWNTO 0)
        );
    END COMPONENT;

    SIGNAL clk       : STD_LOGIC := '0';
    SIGNAL rst       : STD_LOGIC := '1';
    SIGNAL pc        : STD_LOGIC_VECTOR(31 DOWNTO 0);
    SIGNAL instr     : STD_LOGIC_VECTOR(31 DOWNTO 0);
    SIGNAL memwrite  : STD_LOGIC;
    SIGNAL aluout    : STD_LOGIC_VECTOR(31 DOWNTO 0);
    SIGNAL writedata : STD_LOGIC_VECTOR(31 DOWNTO 0);
    SIGNAL readdata  : STD_LOGIC_VECTOR(31 DOWNTO 0);
    SIGNAL sim_done  : BOOLEAN := FALSE;

    CONSTANT CLK_PERIOD : TIME := 10 ns;

    FUNCTION make_itype(
        op  : STD_LOGIC_VECTOR(5 DOWNTO 0);
        rs  : INTEGER;
        rt  : INTEGER;
        imm : INTEGER
    ) RETURN STD_LOGIC_VECTOR IS
    BEGIN
        RETURN op &
               STD_LOGIC_VECTOR(TO_UNSIGNED(rs, 5)) &
               STD_LOGIC_VECTOR(TO_UNSIGNED(rt, 5)) &
               STD_LOGIC_VECTOR(TO_SIGNED(imm, 16));
    END FUNCTION;

    FUNCTION make_rtype(
        rs    : INTEGER;
        rt    : INTEGER;
        rd    : INTEGER;
        funct : STD_LOGIC_VECTOR(5 DOWNTO 0)
    ) RETURN STD_LOGIC_VECTOR IS
    BEGIN
        RETURN "000000" &
               STD_LOGIC_VECTOR(TO_UNSIGNED(rs, 5)) &
               STD_LOGIC_VECTOR(TO_UNSIGNED(rt, 5)) &
               STD_LOGIC_VECTOR(TO_UNSIGNED(rd, 5)) &
               "00000" & funct;
    END FUNCTION;

    CONSTANT OP_ADDI  : STD_LOGIC_VECTOR(5 DOWNTO 0) := "001000";
    CONSTANT OP_SW    : STD_LOGIC_VECTOR(5 DOWNTO 0) := "101011";
    CONSTANT OP_LWR   : STD_LOGIC_VECTOR(5 DOWNTO 0) := "100110";
    CONSTANT FN_ADD   : STD_LOGIC_VECTOR(5 DOWNTO 0) := "100000";
    CONSTANT FN_OR    : STD_LOGIC_VECTOR(5 DOWNTO 0) := "100101";

    TYPE rom_array IS ARRAY (0 TO 63) OF STD_LOGIC_VECTOR(31 DOWNTO 0);
    CONSTANT lwr_rom : rom_array := (
        -- Build $1 = 0x11223344 (0x1122 << 16 | 0x3344) and store at mem[0]
        0  => make_itype(OP_ADDI, 0, 1, 4386),   -- $1 = 0x00001122
        1  => make_rtype(1, 1, 1, FN_ADD),       -- << 1
        2  => make_rtype(1, 1, 1, FN_ADD),       -- << 2
        3  => make_rtype(1, 1, 1, FN_ADD),       -- << 3
        4  => make_rtype(1, 1, 1, FN_ADD),       -- << 4
        5  => make_rtype(1, 1, 1, FN_ADD),       -- << 5
        6  => make_rtype(1, 1, 1, FN_ADD),       -- << 6
        7  => make_rtype(1, 1, 1, FN_ADD),       -- << 7
        8  => make_rtype(1, 1, 1, FN_ADD),       -- << 8
        9  => make_rtype(1, 1, 1, FN_ADD),       -- << 9
        10 => make_rtype(1, 1, 1, FN_ADD),       -- << 10
        11 => make_rtype(1, 1, 1, FN_ADD),       -- << 11
        12 => make_rtype(1, 1, 1, FN_ADD),       -- << 12
        13 => make_rtype(1, 1, 1, FN_ADD),       -- << 13
        14 => make_rtype(1, 1, 1, FN_ADD),       -- << 14
        15 => make_rtype(1, 1, 1, FN_ADD),       -- << 15
        16 => make_rtype(1, 1, 1, FN_ADD),       -- << 16 => $1 = 0x11220000
        17 => make_itype(OP_ADDI, 0, 5, 13124),  -- $5 = 0x00003344
        18 => make_rtype(1, 5, 1, FN_OR),        -- $1 = 0x11223344
        19 => make_itype(OP_SW,   0, 1, 0),      -- mem[0] = 0x11223344

        -- Offset 0 (big-endian): expect 0xFFFFFF11 (R3 R2 R1 preserved, M3 loaded)
        20 => make_itype(OP_ADDI, 0, 2, -1),     -- $2 = 0xFFFFFFFF
        21 => make_itype(OP_LWR,  0, 2,  0),     -- $2 = 0xFFFFFF11
        22 => make_itype(OP_SW,   0, 2, 64),

        -- Offset 1 (big-endian): expect 0xFFFF1122 (R3 R2 preserved, M3 M2 loaded)
        23 => make_itype(OP_ADDI, 0, 2, -1),     -- $2 = 0xFFFFFFFF
        24 => make_itype(OP_LWR,  0, 2,  1),     -- $2 = 0xFFFF1122
        25 => make_itype(OP_SW,   0, 2, 68),

        -- Offset 2 (big-endian): expect 0xFF112233 (R3 preserved, M3 M2 M1 loaded)
        26 => make_itype(OP_ADDI, 0, 2, -1),     -- $2 = 0xFFFFFFFF
        27 => make_itype(OP_LWR,  0, 2,  2),     -- $2 = 0xFF112233
        28 => make_itype(OP_SW,   0, 2, 72),

        -- Offset 3 (big-endian): expect 0x11223344 (all 4 bytes loaded: M3 M2 M1 M0)
        29 => make_itype(OP_ADDI, 0, 2, -1),     -- $2 = 0xFFFFFFFF
        30 => make_itype(OP_LWR,  0, 2,  3),     -- $2 = 0x11223344
        31 => make_itype(OP_SW,   0, 2, 76),

        OTHERS => X"00000000"
    );
BEGIN
    CPU : mips
        PORT MAP (
            clk       => clk,
            reset     => rst,
            pc        => pc,
            instr     => instr,
            memwrite  => memwrite,
            aluout    => aluout,
            writedata => writedata,
            readdata  => readdata
        );

    DMEM_INST : dmem
        PORT MAP (
            clk => clk,
            we  => memwrite,
            a   => aluout,
            wd  => writedata,
            rd  => readdata
        );

    instr <= lwr_rom(TO_INTEGER(UNSIGNED(pc(7 DOWNTO 2))));

    clk_proc : PROCESS
    BEGIN
        WHILE NOT sim_done LOOP
            clk <= '0';
            WAIT FOR CLK_PERIOD / 2;
            clk <= '1';
            WAIT FOR CLK_PERIOD / 2;
        END LOOP;
        WAIT;
    END PROCESS;

    rst_proc : PROCESS
    BEGIN
        rst <= '1';
        WAIT FOR 12 ns;
        rst <= '0';
        WAIT;
    END PROCESS;

    check_proc : PROCESS(clk)
        VARIABLE cycle_count : INTEGER := 0;
        VARIABLE pass_count  : INTEGER := 0;
    BEGIN
        IF falling_edge(clk) AND rst = '0' THEN
            cycle_count := cycle_count + 1;

            IF memwrite = '1' THEN
                CASE TO_INTEGER(UNSIGNED(aluout)) IS
                    WHEN 0 =>
                        ASSERT writedata = X"11223344"
                            REPORT "Setup store to mem[0] failed!" SEVERITY ERROR;

                    WHEN 64 =>
                        IF writedata = X"FFFFFF11" THEN
                            pass_count := pass_count + 1;
                            REPORT "LWR offset 0 passed: 0xFFFFFF11" SEVERITY NOTE;
                        ELSE
                            REPORT "LWR offset 0 failed! Expected 0xFFFFFF11" SEVERITY ERROR;
                            sim_done <= TRUE;
                        END IF;

                    WHEN 68 =>
                        IF writedata = X"FFFF1122" THEN
                            pass_count := pass_count + 1;
                            REPORT "LWR offset 1 passed: 0xFFFF1122" SEVERITY NOTE;
                        ELSE
                            REPORT "LWR offset 1 failed! Expected 0xFFFF1122" SEVERITY ERROR;
                            sim_done <= TRUE;
                        END IF;

                    WHEN 72 =>
                        IF writedata = X"FF112233" THEN
                            pass_count := pass_count + 1;
                            REPORT "LWR offset 2 passed: 0xFF112233" SEVERITY NOTE;
                        ELSE
                            REPORT "LWR offset 2 failed! Expected 0xFF112233" SEVERITY ERROR;
                            sim_done <= TRUE;
                        END IF;

                    WHEN 76 =>
                        IF writedata = X"11223344" AND pass_count = 3 THEN
                            REPORT "All 4 LWR bonus tests (offsets 0..3) passed!" SEVERITY NOTE;
                        ELSE
                            REPORT "LWR offset 3 failed! Expected 0x11223344" SEVERITY ERROR;
                        END IF;
                        sim_done <= TRUE;

                    WHEN OTHERS =>
                        REPORT "Unexpected write at addr=" &
                               INTEGER'IMAGE(TO_INTEGER(UNSIGNED(aluout)))
                               SEVERITY ERROR;
                        sim_done <= TRUE;
                END CASE;
            ELSIF cycle_count > 50 THEN
                REPORT "LWR bonus test timed out!" SEVERITY ERROR;
                sim_done <= TRUE;
            END IF;
        END IF;
    END PROCESS;
END sim;
