`timescale 1ns/1ns

module decoder_2to4 (
    input A1, A0,    // 2  (A1 MSB, A0 LSB)
    output Y3, Y2, Y1, Y0  // 4  one-hot (Y3 for 11, Y2 for 10, Y1 for 01, Y0 for 00)
);

    // 
    assign Y0 = ~A1 & ~A0;  // 00  Y0 = 1
    assign Y1 = ~A1 &  A0;  // 01  Y1 = 1
    assign Y2 =  A1 & ~A0;  // 10  Y2 = 1
    assign Y3 =  A1 &  A0;  // 11  Y3 = 1

endmodule