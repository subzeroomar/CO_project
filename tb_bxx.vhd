LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;
USE IEEE.NUMERIC_STD.ALL;

ENTITY tb_bxx IS
END tb_bxx;

ARCHITECTURE sim OF tb_bxx IS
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

    -- Helper to assemble an I-type instruction word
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

    CONSTANT OP_ADDI : STD_LOGIC_VECTOR(5 DOWNTO 0) := "001000";
    CONSTANT OP_SW   : STD_LOGIC_VECTOR(5 DOWNTO 0) := "101011";
    CONSTANT OP_BLT  : STD_LOGIC_VECTOR(5 DOWNTO 0) := "000101";
    CONSTANT OP_BLE  : STD_LOGIC_VECTOR(5 DOWNTO 0) := "000110";
    CONSTANT OP_BGT  : STD_LOGIC_VECTOR(5 DOWNTO 0) := "000111";
    CONSTANT OP_BGE  : STD_LOGIC_VECTOR(5 DOWNTO 0) := "000001";

    TYPE rom_array IS ARRAY (0 TO 63) OF STD_LOGIC_VECTOR(31 DOWNTO 0);
    CONSTANT bxx_rom : rom_array := (
        -- Initialize: $1 = -5, $2 = +5, $3 = +5, $4 = 0 (score counter)
        0  => make_itype(OP_ADDI, 0, 1, -5),
        1  => make_itype(OP_ADDI, 0, 2,  5),
        2  => make_itype(OP_ADDI, 0, 3,  5),
        3  => make_itype(OP_ADDI, 0, 4,  0),

        -- BLT: taken (-5 < 5), not-taken (5 < 5), not-taken (5 < -5)
        4  => make_itype(OP_BLT,  1, 2,  1),   -- taken -> skip 5
        5  => make_itype(OP_ADDI, 4, 4, 100),  -- fail sentinel
        6  => make_itype(OP_BLT,  2, 3,  1),   -- not taken
        7  => make_itype(OP_ADDI, 4, 4,  1),   -- $4 = 1
        8  => make_itype(OP_BLT,  2, 1,  1),   -- not taken
        9  => make_itype(OP_ADDI, 4, 4,  1),   -- $4 = 2

        -- BLE: taken (-5 <= 5), taken (5 <= 5), not-taken (5 <= -5)
        10 => make_itype(OP_BLE,  1, 2,  1),   -- taken -> skip 11
        11 => make_itype(OP_ADDI, 4, 4, 100),  -- fail sentinel
        12 => make_itype(OP_BLE,  2, 3,  1),   -- taken -> skip 13
        13 => make_itype(OP_ADDI, 4, 4, 100),  -- fail sentinel
        14 => make_itype(OP_BLE,  2, 1,  1),   -- not taken
        15 => make_itype(OP_ADDI, 4, 4,  1),   -- $4 = 3

        -- BGT: taken (5 > -5), not-taken (5 > 5), not-taken (-5 > 5)
        16 => make_itype(OP_BGT,  2, 1,  1),   -- taken -> skip 17
        17 => make_itype(OP_ADDI, 4, 4, 100),  -- fail sentinel
        18 => make_itype(OP_BGT,  2, 3,  1),   -- not taken
        19 => make_itype(OP_ADDI, 4, 4,  1),   -- $4 = 4
        20 => make_itype(OP_BGT,  1, 2,  1),   -- not taken
        21 => make_itype(OP_ADDI, 4, 4,  1),   -- $4 = 5

        -- BGE: taken (5 >= -5), taken (5 >= 5), not-taken (-5 >= 5)
        22 => make_itype(OP_BGE,  2, 1,  1),   -- taken -> skip 23
        23 => make_itype(OP_ADDI, 4, 4, 100),  -- fail sentinel
        24 => make_itype(OP_BGE,  2, 3,  1),   -- taken -> skip 25
        25 => make_itype(OP_ADDI, 4, 4, 100),  -- fail sentinel
        26 => make_itype(OP_BGE,  1, 2,  1),   -- not taken
        27 => make_itype(OP_ADDI, 4, 4,  1),   -- $4 = 6

        -- Store final score (expected 6) to address 88
        28 => make_itype(OP_SW,   0, 4, 88),
        OTHERS => X"00000000"
    );
BEGIN
    CPU : ENTITY work.mips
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

    DMEM_INST : ENTITY work.dmem
        PORT MAP (
            clk => clk,
            we  => memwrite,
            a   => aluout,
            wd  => writedata,
            rd  => readdata
        );

    -- Local instruction ROM for bonus bxx verification
    instr <= bxx_rom(TO_INTEGER(UNSIGNED(pc(7 DOWNTO 2))));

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
    BEGIN
        IF falling_edge(clk) AND rst = '0' THEN
            cycle_count := cycle_count + 1;

            IF memwrite = '1' THEN
                IF TO_INTEGER(UNSIGNED(aluout)) = 88 AND TO_INTEGER(UNSIGNED(writedata)) = 6 THEN
                    REPORT "All bxx bonus tests (blt, ble, bgt, bge) passed! score=6 at addr=88"
                        SEVERITY NOTE;
                ELSE
                    REPORT "bxx bonus test failed! addr=" &
                           INTEGER'IMAGE(TO_INTEGER(UNSIGNED(aluout))) &
                           " score=" &
                           INTEGER'IMAGE(TO_INTEGER(UNSIGNED(writedata))) &
                           " (expected addr=88, score=6)"
                           SEVERITY ERROR;
                END IF;
                sim_done <= TRUE;
            ELSIF cycle_count > 40 THEN
                REPORT "bxx bonus test timed out!" SEVERITY ERROR;
                sim_done <= TRUE;
            END IF;
        END IF;
    END PROCESS;
END sim;
