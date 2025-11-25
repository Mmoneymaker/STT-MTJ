module Decoder(
    input [1:0] addr,    // e.g., Addr1i

    output reg [3:0] row_sel 
   );
 // m=256one-hot );
always @(*) begin
         row_sel =0;
         row_sel[addr] = 1;  // one-hotcase
           end
endmodule