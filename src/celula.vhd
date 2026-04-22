library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
-- library UNISIM;
-- use UNISIM.VComponents.all;

entity celula is
    GENERIC	(
        g_NiNPUTS : INTEGER :=5;
        g_REGLA   : STD_LOGIC_VECTOR(32-1 downto 0) := x"96_69_69_96"
    );
    PORT (
        Salida   : OUT STD_LOGIC;
        Entradas : IN  STD_LOGIC_VECTOR(g_NiNPUTS-1 downto 0);
        init     : IN  STD_LOGIC;
        reset    : IN  STD_LOGIC
    );
end celula;

architecture Behavioral of celula is
    --constant RULE : STD_LOGIC_VECTOR(2**g_NiNPUTS-1 downto 0) := STD_LOGIC_VECTOR(g_REGLA); --STD_LOGIC_VECTOR(2**g_NiNPUTS-1 downto 0) := x"96696996"; -- x"69969669" o x"96696996"
    
    signal respuesta : STD_LOGIC;

    attribute DONT_TOUCH : string;
    attribute DONT_TOUCH of respuesta :signal is "TRUE";
    
begin

    respuesta <= STD_LOGIC(g_REGLA(to_integer(unsigned(Entradas)))); 
    Salida <= respuesta when reset='0' else init;

end Behavioral;
