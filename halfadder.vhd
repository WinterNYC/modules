library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity halfadder is
Port ( 
    a_in : in std_logic;
    b_in : in std_logic; 
    s_out : out std_logic; 
    c_out : out std_logic
    );
end halfadder;

architecture Behavioral of halfadder is
begin

    s_out <= a_in XOR b_in; 
    c_out <= a_in AND b_in; 

end Behavioral;
