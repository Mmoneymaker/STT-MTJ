//Verilog HDL for "Trueimc", "MUX" "functional"


module MUX (
   input [2:0]k,
   input k3,
   input Out0,
   input Out0_bar,
   input Out1,
   input Out1_bar,
   output reg data
);


  always@(*)
    begin 
      case(k)
        3'b000:data=Out0;
        3'b001:data=Out0_bar;
        3'b010:data=Out1;
        3'b011:data=Out1_bar;
        3'b100:data=0;
        3'b101:data=0;
        3'b110:data=0;
        3'b111:data=1;
      endcase 
    end 
endmodule
