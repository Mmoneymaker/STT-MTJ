`timescale 1ns/1ns

module stim_decoder_tb (
    output Y3, Y2, Y1, Y0  // 
);
    reg A1,A0;  // 


    // 
    assign Y0 = ~A1 & ~A0;  // 00  Y0 = 1
    assign Y1 = ~A1 &  A0;  // 01  Y1 = 1
    assign Y2 =  A1 & ~A0;  // 10  Y2 = 1
    assign Y3 =  A1 &  A0;  // 11  Y3 = 1

    initial begin
        A1 = 0; A0 = 0;
    end

    // 
    initial begin
        #0;   // 00: Y0=1
        #20; A1 = 0; A0 = 1;  // 01: Y1=1
        #20; A1 = 1; A0 = 0;  // 10: Y2=1
        #20; A1 = 1; A0 = 1;  // 11: Y3=1
        #20; $finish;
    end

endmodule