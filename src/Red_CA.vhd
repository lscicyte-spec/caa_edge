library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity Red_CA is
    GENERIC	(
        g_NcELULAS : NATURAL :=5;
        g_NiNPUTS  : NATURAL :=5;
        g_REGLA    : STD_LOGIC_VECTOR(32-1 downto 0) := x"96_69_69_96"
    );
    PORT (
        Salidas  : OUT STD_LOGIC_VECTOR(g_NcELULAS-1 downto 0);
        Entradas : IN  STD_LOGIC_VECTOR(g_NcELULAS-1 downto 0);
        reset    : IN  STD_LOGIC
    );
end Red_CA;

architecture Behavioral of Red_CA is
    constant c_SPAN  : natural := natural(g_NiNPUTS/natural(2));

    type entrada_CA is array (g_NcELULAS-1 downto 0) of STD_LOGIC_VECTOR(g_NiNPUTS-1 downto 0);
    signal ent : entrada_CA;

    signal sal : STD_LOGIC_VECTOR(g_NcELULAS-1 downto 0);
    
    function gen_1010(n : positive) return std_logic_vector is
        variable v : std_logic_vector(n-1 downto 0);
    begin
        for i in v'range loop
          if (i mod 2 = 0) then
            v(i) := '0';
          else
            v(i) := '1';
          end if;
        end loop;
        return v;
    end function;
    
    constant ini : STD_LOGIC_VECTOR(g_NcELULAS-1 downto 0) := "1111010011111111"; --gen_1010(g_NcELULAS); 

    component celula is
        GENERIC	(
            g_NiNPUTS : INTEGER :=5;
            g_REGLA   : STD_LOGIC_VECTOR(32-1 downto 0) := x"96_69_69_96"
        );
        PORT (
            Salida   : OUT STD_LOGIC;
            Entradas : IN  STD_LOGIC_vector(g_NiNPUTS-1 downto 0);
            init     : IN  STD_LOGIC;
            reset    : IN  STD_LOGIC
        );
    end component;

    attribute DONT_TOUCH : string;
    attribute DONT_TOUCH of fg_cell : label  is "TRUE";
    attribute DONT_TOUCH of celula  : component is "TRUE";
        
--    attribute ALLOW_COMBINATORIAL_LOOPS : string;
--    attribute ALLOW_COMBINATORIAL_LOOPS of fg_cell : label     is "TRUE";
--    attribute ALLOW_COMBINATORIAL_LOOPS of celula  : component is "TRUE";

begin

    fg_cell :
    for c in 0 to g_NcELULAS-1 generate
        fg_inputs :
        for i in 0 to g_NiNPUTS-1 generate
            ent(c)(i) <= Entradas((c-c_SPAN+i) mod g_NcELULAS);
        end generate; --fg_inputs
        u_cell: celula
        GENERIC	MAP(
            g_NiNPUTS => g_NiNPUTS,
            g_REGLA   => g_REGLA
        )
        PORT MAP (
            Salida   => sal(c),
            Entradas => ent(c),
            init     => ini(c),
            reset    => reset
        );
    end generate; --fg_cell
    
    Salidas <= sal; 

end Behavioral;