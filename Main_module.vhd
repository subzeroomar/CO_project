LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;

ENTITY Main_module IS
    PORT (
        CLK       : IN  STD_LOGIC;
        RST       : IN  STD_LOGIC;
        Writedata : OUT STD_LOGIC_VECTOR(31 DOWNTO 0);
        dataadr   : OUT STD_LOGIC_VECTOR(31 DOWNTO 0);
        memwrite  : OUT STD_LOGIC
    );
END Main_module;

ARCHITECTURE Structural OF Main_module IS
    SIGNAL pc, instr, readdata : STD_LOGIC_VECTOR(31 DOWNTO 0);
    SIGNAL aluout_i, writedata_i : STD_LOGIC_VECTOR(31 DOWNTO 0);
    SIGNAL memwrite_i : STD_LOGIC;
BEGIN
    CPU : ENTITY work.mips
        PORT MAP (
            clk       => CLK,
            reset     => RST,
            pc        => pc,
            instr     => instr,
            memwrite  => memwrite_i,
            aluout    => aluout_i,
            writedata => writedata_i,
            readdata  => readdata
        );

    IMEM_INST : ENTITY work.imem
        PORT MAP (
            a  => pc,
            rd => instr
        );

    DMEM_INST : ENTITY work.dmem
        PORT MAP (
            clk => CLK,
            we  => memwrite_i,
            a   => aluout_i,
            wd  => writedata_i,
            rd  => readdata
        );

    Writedata <= writedata_i;
    dataadr   <= aluout_i;
    memwrite  <= memwrite_i;
END Structural;
