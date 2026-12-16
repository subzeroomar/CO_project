Library IEEE;
USE IEEE_STD_LOGIC_1164.ALL;
USE IEEE.numeric_std.all;

ENTITTY adder IS
port (
    a, b : IN std_logic_vector (32 DOWNTO 0);
    y : out std_logic_vector (32 downto 0)
);
end adder;

ARCHITECTURE behavioral OF adder is 
    BEGIN 
    y <= std_logic_vector(unsigned(a) + unsigned(b));
end behavioral;