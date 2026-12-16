LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;
USE IEEE.STD_LOGIC_UNSIGNED.ALL;

ENTITY alu32 IS
    PORT ( data1, data2 : IN STD_LOGIC_VECTOR(31 DOWNTO 0);
           aluop : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
           zflag : OUT STD_LOGIC;
           ltflag : OUT STD_LOGIC;
           dataout : OUT STD_LOGIC_VECTOR(31 DOWNTO 0) );
END alu32;

ARCHITECTURE synth OF alu32 IS
    SIGNAL S, BB : STD_LOGIC_VECTOR(31 DOWNTO 0);
    SIGNAL slt_ovf, slt_bit : STD_LOGIC;
BEGIN
    BB <= (NOT data2) WHEN (aluop = "0110" OR aluop = "0111") ELSE data2;
    S <= data1 + BB + '1' WHEN (aluop = "0110" OR aluop = "0111")
         ELSE data1 + data2;

    slt_ovf <= (data1(31) XOR data2(31)) AND (S(31) XOR data1(31));
    slt_bit <= S(31) XOR slt_ovf;

    dataout <= data1 AND data2 WHEN aluop = "0000" ELSE
               data1 OR data2 WHEN aluop = "0001" ELSE
               S WHEN aluop = "0010" OR aluop = "0110" ELSE
               data1 NOR data2 WHEN aluop = "1100" ELSE
               ("0000000000000000000000000000000" & slt_bit) WHEN aluop = "0111" ELSE
               X"00000000";

    zflag <= '1' WHEN dataout = X"00000000" ELSE '0';
    ltflag <= slt_bit;

END synth;
