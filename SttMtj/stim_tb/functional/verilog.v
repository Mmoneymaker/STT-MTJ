`timescale 1ns/1ns

module stim_tb (
    output A, B  // 
);
    reg A_int, B_int;
    assign A = A_int;
    assign B = B_int;

    initial begin
        A_int = 0; B_int = 0;
    end

    //  2ns 
    initial begin
        #0;   // 00
        #2; A_int = 0; B_int = 1;  // 01
        #2; A_int = 1; B_int = 0;  // 10
        #2; A_int = 1; B_int = 1;  // 11
        #2; $finish;
    end

endmodule