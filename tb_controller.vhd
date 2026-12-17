LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;

ENTITY tb_controller IS
END tb_controller;

ARCHITECTURE sim OF tb_controller IS
    SIGNAL op         : STD_LOGIC_VECTOR(5 DOWNTO 0) := (OTHERS => '0');
    SIGNAL funct      : STD_LOGIC_VECTOR(5 DOWNTO 0) := (OTHERS => '0');
    SIGNAL zero       : STD_LOGIC := '0';
    SIGNAL ltflag     : STD_LOGIC := '0';
    SIGNAL memtoreg   : STD_LOGIC;
    SIGNAL memwrite   : STD_LOGIC;
    SIGNAL pcsrc      : STD_LOGIC;
    SIGNAL alusrc     : STD_LOGIC;
    SIGNAL regdst     : STD_LOGIC;
    SIGNAL regwrite   : STD_LOGIC;
    SIGNAL jump       : STD_LOGIC;
    SIGNAL lwr_en     : STD_LOGIC;
    SIGNAL alucontrol : STD_LOGIC_VECTOR(3 DOWNTO 0);
BEGIN
    uut : ENTITY work.controller
        PORT MAP (
            op         => op,
            funct      => funct,
            zero       => zero,
            ltflag     => ltflag,
            memtoreg   => memtoreg,
            memwrite   => memwrite,
            pcsrc      => pcsrc,
            alusrc     => alusrc,
            regdst     => regdst,
            regwrite   => regwrite,
            jump       => jump,
            lwr_en     => lwr_en,
            alucontrol => alucontrol
        );

    stim : PROCESS
        PROCEDURE check_ctrl(
            CONSTANT label_str   : IN STRING;
            CONSTANT exp_rw      : IN STD_LOGIC;
            CONSTANT exp_rdst    : IN STD_LOGIC;
            CONSTANT exp_asrc    : IN STD_LOGIC;
            CONSTANT exp_pcsrc   : IN STD_LOGIC;
            CONSTANT exp_mw      : IN STD_LOGIC;
            CONSTANT exp_m2r     : IN STD_LOGIC;
            CONSTANT exp_jmp     : IN STD_LOGIC;
            CONSTANT exp_lwr     : IN STD_LOGIC;
            CONSTANT exp_aluctrl : IN STD_LOGIC_VECTOR(3 DOWNTO 0)
        ) IS
        BEGIN
            WAIT FOR 10 ns;
            ASSERT regwrite = exp_rw AND regdst = exp_rdst AND alusrc = exp_asrc AND
                   pcsrc = exp_pcsrc AND memwrite = exp_mw AND memtoreg = exp_m2r AND
                   jump = exp_jmp AND lwr_en = exp_lwr AND alucontrol = exp_aluctrl
                REPORT "Controller mismatch for " & label_str
                SEVERITY ERROR;
        END PROCEDURE;
    BEGIN
        -- 1. R-type instructions (opcode = 000000)
        op <= "000000"; zero <= '0'; ltflag <= '0';

        funct <= "100000"; check_ctrl("R-type ADD", '1', '1', '0', '0', '0', '0', '0', '0', "0010");
        funct <= "100010"; check_ctrl("R-type SUB", '1', '1', '0', '0', '0', '0', '0', '0', "0110");
        funct <= "100100"; check_ctrl("R-type AND", '1', '1', '0', '0', '0', '0', '0', '0', "0000");
        funct <= "100101"; check_ctrl("R-type OR",  '1', '1', '0', '0', '0', '0', '0', '0', "0001");
        funct <= "101010"; check_ctrl("R-type SLT", '1', '1', '0', '0', '0', '0', '0', '0', "0111");
        funct <= "100111"; check_ctrl("R-type NOR", '1', '1', '0', '0', '0', '0', '0', '0', "1100");

        -- 2. I-type & J-type base instructions + bonus lwr
        funct <= "000000";
        op <= "100011"; check_ctrl("lw",   '1', '0', '1', '0', '0', '1', '0', '0', "0010");
        op <= "100110"; check_ctrl("lwr",  '1', '0', '1', '0', '0', '1', '0', '1', "0010");
        op <= "101011"; check_ctrl("sw",   '0', '0', '1', '0', '1', '0', '0', '0', "0010");
        op <= "001000"; check_ctrl("addi", '1', '0', '1', '0', '0', '0', '0', '0', "0010");
        op <= "000010"; check_ctrl("j",    '0', '0', '0', '0', '0', '0', '1', '0', "0010");

        -- 3. Branches: beq + bonus bxx (blt, ble, bgt, bge) across (<, ==, >)
        -- beq ("000100")
        op <= "000100";
        zero <= '1'; ltflag <= '0'; check_ctrl("beq (eq)", '0', '0', '0', '1', '0', '0', '0', '0', "0110");
        zero <= '0'; ltflag <= '1'; check_ctrl("beq (lt)", '0', '0', '0', '0', '0', '0', '0', '0', "0110");
        zero <= '0'; ltflag <= '0'; check_ctrl("beq (gt)", '0', '0', '0', '0', '0', '0', '0', '0', "0110");

        -- blt ("000101")
        op <= "000101";
        zero <= '1'; ltflag <= '0'; check_ctrl("blt (eq)", '0', '0', '0', '0', '0', '0', '0', '0', "0110");
        zero <= '0'; ltflag <= '1'; check_ctrl("blt (lt)", '0', '0', '0', '1', '0', '0', '0', '0', "0110");
        zero <= '0'; ltflag <= '0'; check_ctrl("blt (gt)", '0', '0', '0', '0', '0', '0', '0', '0', "0110");

        -- ble ("000110")
        op <= "000110";
        zero <= '1'; ltflag <= '0'; check_ctrl("ble (eq)", '0', '0', '0', '1', '0', '0', '0', '0', "0110");
        zero <= '0'; ltflag <= '1'; check_ctrl("ble (lt)", '0', '0', '0', '1', '0', '0', '0', '0', "0110");
        zero <= '0'; ltflag <= '0'; check_ctrl("ble (gt)", '0', '0', '0', '0', '0', '0', '0', '0', "0110");

        -- bgt ("000111")
        op <= "000111";
        zero <= '1'; ltflag <= '0'; check_ctrl("bgt (eq)", '0', '0', '0', '0', '0', '0', '0', '0', "0110");
        zero <= '0'; ltflag <= '1'; check_ctrl("bgt (lt)", '0', '0', '0', '0', '0', '0', '0', '0', "0110");
        zero <= '0'; ltflag <= '0'; check_ctrl("bgt (gt)", '0', '0', '0', '1', '0', '0', '0', '0', "0110");

        -- bge ("000001")
        op <= "000001";
        zero <= '1'; ltflag <= '0'; check_ctrl("bge (eq)", '0', '0', '0', '1', '0', '0', '0', '0', "0110");
        zero <= '0'; ltflag <= '1'; check_ctrl("bge (lt)", '0', '0', '0', '0', '0', '0', '0', '0', "0110");
        zero <= '0'; ltflag <= '0'; check_ctrl("bge (gt)", '0', '0', '0', '1', '0', '0', '0', '0', "0110");

        -- 4. Unknown opcode safe defaults
        op <= "111111"; zero <= '1'; ltflag <= '1';
        check_ctrl("unknown opcode", '0', '0', '0', '0', '0', '0', '0', '0', "0010");

        REPORT "All controller test cases passed!" SEVERITY NOTE;
        WAIT;
    END PROCESS;
END sim;
