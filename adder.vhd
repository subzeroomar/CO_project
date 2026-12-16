Library IEEE;
USE IEEE.STD_LOGIC_1164.ALL;
USE IEEE.numeric_std.all;

ENTITY adder IS
port (
    a, b : IN std_logic_vector (31 DOWNTO 0);
    y : out std_logic_vector (31 downto 0)
);
end adder;

ARCHITECTURE behavioral OF adder is 
    BEGIN 
    y <= std_logic_vector(unsigned(a) + unsigned(b));
end behavioral;