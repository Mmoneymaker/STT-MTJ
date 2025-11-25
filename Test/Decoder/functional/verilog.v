//Verilog HDL for "Trueimc", "Decoder" "functional"


//Verilog HDL for "Trueimc", "Decoder" "functional"


module Decoder (
    input [7:0] addr,    // e.g., Addr1i
    input en,
    output reg [255:0] row_sel 
   );
 // m=256one-hot );
always @(*) begin
        row_sel = 0;
        if (en) row_sel[addr] = 1;  // one-hotcase
           end
endmodule

