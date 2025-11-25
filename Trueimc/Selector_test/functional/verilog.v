 module Selector_test #(
    parameter M = 4  // 
) (
    input [M-1:0] row_i_sel,  // ione-hot
    input [M-1:0] row_j_sel,  // jone-hot
    input [3:0] Kin,            // 
    output reg [M-1:0] WLL,   // 
    output reg [M-1:0] WLR,    // 
    output reg [3:0] K
);
    wire K3 = Kin[3];  // 

    always @(*) begin
        if (K3 == 1'b1) begin  // WL for ij
            WLL = row_i_sel | row_j_sel;
            WLR = row_i_sel | row_j_sel;
        end else begin  // WLL[i]=1, WLR[j]=10
            WLL = row_i_sel;  // i
            WLR = row_j_sel;  // j
        end
    end

    always@(*)begin
       if(row_i_sel!=row_j_sel)
         begin
               K=Kin;
         end
         else 
            begin
              K=Kin&(4'b0111);
             end      
               end 
endmodule