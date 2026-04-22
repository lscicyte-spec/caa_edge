library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity top is
    PORT (
        Salidas  : OUT STD_LOGIC_VECTOR(16-1 downto 0);
        Entradas : IN  STD_LOGIC_VECTOR(16-1 downto 0);
        reset    : IN  STD_LOGIC
    );
end top;

architecture Behavioral of top is
    constant c_NiNPUTS  : NATURAL :=  5;
    constant c_NcELULAS : NATURAL := Salidas'length;
    constant c_REGLA    : STD_LOGIC_VECTOR(32-1 downto 0) := x"96_69_69_96"; -- x"69_96_96_69" (1_771_476_585) o x"96_69_69_96" (2_523_490_710)

    component Red_CA is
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
    end component Red_CA;

begin
    u_red: Red_CA
    GENERIC	MAP (
        g_NcELULAS => c_NcELULAS,
        g_NiNPUTS  => c_NiNPUTS,
        g_REGLA    => c_REGLA
    )
    PORT MAP (
        Salidas  => Salidas,
        Entradas => Entradas,
        reset    => reset
    );

end architecture;