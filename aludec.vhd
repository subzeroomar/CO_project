LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;

ENTITY aludec IS
    PORT (
        funct        : IN  STD_LOGIC_VECTOR(5 DOWNTO 0);
        aluop        : IN  STD_LOGIC_VECTOR(1 DOWNTO 0);
        alucontrol   : OUT STD_LOGIC_VECTOR(3 DOWNTO 0);
        lwr_memtoreg : OUT STD_LOGIC
    );
END aludec;

ARCHITECTURE Behavioral OF aludec IS
BEGIN
    PROCESS(aluop, funct)
    BEGIN
        alucontrol   <= "0000";
        lwr_memtoreg <= '0';
        CASE aluop IS
            WHEN "00" => alucontrol <= "0010"; -- ADD (lw, sw, addi)
            WHEN "01" => alucontrol <= "0110"; -- SUB (beq)
            WHEN OTHERS =>                     -- R-type ("10")
                CASE funct IS
                    WHEN "100000" => alucontrol <= "0010"; -- ADD
                    WHEN "100010" => alucontrol <= "0110"; -- SUB
                    WHEN "100100" => alucontrol <= "0000"; -- AND
                    WHEN "100101" => alucontrol <= "0001"; -- OR
                    WHEN "101010" => alucontrol <= "0111"; -- SLT
                    WHEN "100111" => alucontrol <= "1100"; -- NOR
                    WHEN "100110" =>
                        alucontrol   <= "0010";
                        lwr_memtoreg <= '1';
                    WHEN OTHERS   => alucontrol <= "0000"; -- default
                END CASE;
        END CASE;
    END PROCESS;
END Behavioral;