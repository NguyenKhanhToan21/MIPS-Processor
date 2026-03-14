library verilog;
use verilog.vl_types.all;
entity ALU32 is
    port(
        \IF\            : out    vl_logic;
        I               : out    vl_logic_vector(31 downto 0);
        S0              : in     vl_logic;
        S1              : in     vl_logic;
        A               : in     vl_logic_vector(31 downto 0);
        B               : in     vl_logic_vector(31 downto 0);
        Y               : out    vl_logic_vector(31 downto 0);
        S2              : in     vl_logic
    );
end ALU32;
