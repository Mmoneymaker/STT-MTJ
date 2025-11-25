// Verilog HDL for "nand_tb", "functional"
`timescale 1ns/1ns

module nand_gate (
    output reg A, B  // 
);

initial begin
    A = 0; 
    B = 0;
end

always begin
    #2 A = ~A;  // A  2 ns 
end

always begin
    #1 B = ~B;  // B  1 ns 
end

endmodule