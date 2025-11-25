module logic_selector #(
    parameter M = 256  // 
) (
    input [M-1:0] row_i_sel,  // ione-hot
    input [M-1:0] row_j_sel,  // jone-hot
    input [3:0] K,            // 
    output reg [M-1:0] WLL,   // 
    output reg [M-1:0] WLR    // 
);
    wire K3 = K[3];  // 

    always @(*) begin
        if (K3 == 1'b1) begin  // WL for ij
            WLL = row_i_sel | row_j_sel;
            WLR = row_i_sel | row_j_sel;
        end else begin  // WLL[i]=1, WLR[j]=10
            WLL = row_i_sel;  // i
            WLR = row_j_sel;  // j
        end
    end
endmodule