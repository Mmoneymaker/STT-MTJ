//Verilog HDL for "Trueimc", "Decoder" "functional"


module Decoder_test (
    input [1:0] addr,    // e.g., Addr1i
    input en,
    output reg [3:0] row_sel 
   );
 // m=256one-hot );
always @(*) begin
        row_sel = 0;
        if (en) row_sel[addr] = 1;  // one-hotcase
           end
endmodule
