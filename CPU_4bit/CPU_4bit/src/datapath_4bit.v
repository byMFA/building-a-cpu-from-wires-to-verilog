module datapath_4bit(

    input datapath_clk,
    input datapath_reset,

    input datapath_load_R0,
    input datapath_load_R1,

    input [3:0] datapath_data_in,
    input [1:0] datapath_islem_sec,

    output [3:0] datapath_alu_result

);
wire [3:0] datapath_R0;
wire [3:0] datapath_R1;



register_bank BANK(

    .bank_clk(datapath_clk),
    .bank_reset(datapath_reset),

    .bank_load_R0(datapath_load_R0),
    .bank_load_R1(datapath_load_R1),

    .bank_data_in(datapath_data_in),

    .bank_r0(datapath_R0),
    .bank_r1(datapath_R1)
    

);
alu_4bit ALU(

    .alu_a(datapath_R0),
    .alu_b(datapath_R1),

    .alu_islem_sec(datapath_islem_sec),

    .alu_result(datapath_alu_result)

);

endmodule