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

    clk <= NOT clk AFTER CLK_PERIOD / 2;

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
    BEGIN
        IF falling_edge(clk) THEN
            IF memwrite = '1' THEN
                IF TO_INTEGER(UNSIGNED(dataadr)) = 84 AND TO_INTEGER(UNSIGNED(writedata)) = 7 THEN
                    REPORT "Simulation succeeded: wrote 7 to address 84!" SEVERITY NOTE;
                ELSIF TO_INTEGER(UNSIGNED(dataadr)) /= 80 THEN
                    REPORT "Unexpected write! addr=" &
                           INTEGER'IMAGE(TO_INTEGER(UNSIGNED(dataadr))) &
                           " data=" &
                           INTEGER'IMAGE(TO_INTEGER(UNSIGNED(writedata)))
                           SEVERITY ERROR;
                END IF;
            END IF;
        END IF;
    END PROCESS;
END sim;
