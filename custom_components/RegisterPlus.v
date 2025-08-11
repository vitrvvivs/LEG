module RegisterPlus (clk, rst, Self_register_ID, Load_register_B, Load_register_A, Save_value, Save_register, swap, Save_Value_B, Output_B, Output_A);
  parameter UUID = 0;
  parameter NAME = "";
  input wire clk;
  input wire rst;

  input  wire [7:0] Self_register_ID;
  input  wire [7:0] Load_register_B;
  input  wire [7:0] Load_register_A;
  input  wire [7:0] Save_value;
  input  wire [7:0] Save_register;
  input  wire [0:0] swap;
  input  wire [7:0] Save_Value_B;
  output  wire [7:0] Output_B;
  output  wire [7:0] Output_A;

  TC_Register # (.UUID(64'd1 ^ UUID), .BIT_WIDTH(64'd8)) Register8_0 (.clk(clk), .rst(rst), .load(wire_7), .save(wire_4), .in(wire_6), .out(wire_0));
  TC_Constant # (.UUID(64'd2 ^ UUID), .BIT_WIDTH(64'd1), .value(1'd1)) On_1 (.out(wire_7));
  TC_Switch # (.UUID(64'd3587491547824661070 ^ UUID), .BIT_WIDTH(64'd8)) Output8z_2 (.en(wire_13), .in(wire_0), .out(Output_B));
  TC_Equal # (.UUID(64'd3488580824934940812 ^ UUID), .BIT_WIDTH(64'd8)) Equal8_3 (.in0(wire_1), .in1(wire_8), .out(wire_13));
  TC_Equal # (.UUID(64'd2103449438278650355 ^ UUID), .BIT_WIDTH(64'd8)) Equal8_4 (.in0(wire_1), .in1(wire_10), .out(wire_2));
  TC_Switch # (.UUID(64'd2941084676224873314 ^ UUID), .BIT_WIDTH(64'd8)) Output8z_5 (.en(wire_14), .in(wire_0), .out(Output_A));
  TC_Equal # (.UUID(64'd2790527767340106520 ^ UUID), .BIT_WIDTH(64'd8)) Equal8_6 (.in0(wire_1), .in1(wire_12), .out(wire_14));
  TC_Mux # (.UUID(64'd2878409956739060681 ^ UUID), .BIT_WIDTH(64'd8)) Mux8_7 (.sel(wire_9), .in0(wire_3), .in1(wire_11), .out(wire_6));
  TC_And # (.UUID(64'd3621077526410451271 ^ UUID), .BIT_WIDTH(64'd1)) And_8 (.in0(wire_5), .in1(wire_14), .out(wire_9));
  TC_Or # (.UUID(64'd2610435313908620461 ^ UUID), .BIT_WIDTH(64'd1)) Or_9 (.in0(wire_2), .in1(wire_9), .out(wire_4));

  wire [7:0] wire_0;
  wire [7:0] wire_1;
  assign wire_1 = Self_register_ID;
  wire [0:0] wire_2;
  wire [7:0] wire_3;
  assign wire_3 = Save_value;
  wire [0:0] wire_4;
  wire [0:0] wire_5;
  assign wire_5 = swap;
  wire [7:0] wire_6;
  wire [0:0] wire_7;
  wire [7:0] wire_8;
  assign wire_8 = Load_register_B;
  wire [0:0] wire_9;
  wire [7:0] wire_10;
  assign wire_10 = Save_register;
  wire [7:0] wire_11;
  assign wire_11 = Save_Value_B;
  wire [7:0] wire_12;
  assign wire_12 = Load_register_A;
  wire [0:0] wire_13;
  wire [0:0] wire_14;

endmodule
