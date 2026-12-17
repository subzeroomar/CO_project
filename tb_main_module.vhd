LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;
USE IEEE.NUMERIC_STD.ALL;

ENTITY tb_main_module IS
END tb_main_module;

ARCHITECTURE sim OF tb_main_module IS
    SIGNAL clk       : STD_LOGIC := '0';
    SIGNAL rst       : STD_LOGIC := '1';
    SIGNAL writedata : STD_LOGIC_VECTOR(31 DOWNTO 0);
    SIGNAL dataadr   : STD_LOGIC_VECTOR(31 DOWNTO 0);
    SIGNAL memwrite  : STD_LOGIC;
    SIGNAL sim_done  : BOOLEAN := FALSE;

    CONSTANT CLK_PERIOD : TIME := 10 ns;
BEGIN
    uut : ENTITY work.Main_module
        PORT MAP (
            CLK       => clk,
            RST       => rst,
            Writedata => writedata,
            dataadr   => dataadr,
            memwrite  => memwrite
        );

    -- Stop clock cleanly once the final store completes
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

    -- Hold reset across the first rising edge, then release
    rst_proc : PROCESS
    BEGIN
        rst <= '1';
        WAIT FOR 12 ns;
        rst <= '0';
        WAIT;
    END PROCESS;

    -- Check memory writes halfway through each cycle (falling edge)
    check_proc : PROCESS(clk)
        VARIABLE saw_addr_80 : BOOLEAN := FALSE;
        VARIABLE cycle_count : INTEGER := 0;
    BEGIN
        IF falling_edge(clk) AND rst = '0' THEN
            cycle_count := cycle_count + 1;

            IF memwrite = '1' THEN
                IF TO_INTEGER(UNSIGNED(dataadr)) = 80 THEN
                    IF TO_INTEGER(UNSIGNED(writedata)) = 7 THEN
                        saw_addr_80 := TRUE;
                        REPORT "Intermediate check passed: wrote 7 to address 80" SEVERITY NOTE;
                    ELSE
                        REPORT "Write to address 80 failed! Expected 7, got " &
                               INTEGER'IMAGE(TO_INTEGER(UNSIGNED(writedata)))
                               SEVERITY ERROR;
                        sim_done <= TRUE;
                    END IF;

                ELSIF TO_INTEGER(UNSIGNED(dataadr)) = 84 THEN
                    IF saw_addr_80 AND TO_INTEGER(UNSIGNED(writedata)) = 7 THEN
                        REPORT "Simulation succeeded: wrote 7 to address 84!" SEVERITY NOTE;
                    ELSE
                        REPORT "Write to address 84 failed! saw_addr_80=" &
                               BOOLEAN'IMAGE(saw_addr_80) &
                               " data=" &
                               INTEGER'IMAGE(TO_INTEGER(UNSIGNED(writedata)))
                               SEVERITY ERROR;
                    END IF;
                    sim_done <= TRUE;

                ELSE
                    REPORT "Unexpected write! addr=" &
                           INTEGER'IMAGE(TO_INTEGER(UNSIGNED(dataadr))) &
                           " data=" &
                           INTEGER'IMAGE(TO_INTEGER(UNSIGNED(writedata)))
                           SEVERITY ERROR;
                    sim_done <= TRUE;
                END IF;
            ELSIF cycle_count > 40 THEN
                REPORT "Simulation timed out without writing to address 84!" SEVERITY ERROR;
                sim_done <= TRUE;
            END IF;
        END IF;
    END PROCESS;
END sim;
