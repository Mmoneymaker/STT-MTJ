//Verilog HDL for "SttMtj", "twofour" "functional"


module twofour ( 
        input in0,
            input in1,
          input en,
         output out0,
        output out1,
         output out2,
      output out3
);

wire [1:0] in;
reg  [3:0] out_reg;

assign in[0]=in0;
assign in[1]=in1;
assign out0=out_reg[0];
assign out1=out_reg[1];
assign out2=out_reg[2];
assign out3=out_reg[3];

always@(*)
  begin 
    if(en)
     begin 
      case(in)
        2'b00:out_reg=4'b0001;
        2'b01:out_reg=4'b0010;
        2'b10:out_reg=4'b0100;
        2'b11:out_reg=4'b1000;
      endcase
     end
    else 
     begin 
      out_reg=4'b0000;
     end
  end

endmodule
