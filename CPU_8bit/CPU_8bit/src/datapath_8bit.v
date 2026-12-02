module datapath_8bit(
    input datapath_clk,
    input datapath_reset,

    input [1:0]datapath_kaynak_ne_icdis,
    input [2:0]datapath_hedef_register,
    input [2:0]datapath_kaynak_register,
    input datapath_load,

    input [2:0] datapath_alu_a_secici,
    input [2:0] datapath_alu_b_secici,


    input [7:0] datapath_data_in,
    input [1:0] datapath_islem_sec,

    output [7:0] datapath_alu_result

);
wire [7:0] datapath_R0;
wire [7:0] datapath_R1;
wire [7:0] datapath_R2;
wire [7:0] datapath_R3;
//wire [7:0] datapath_R4;
// eğer register eklersek



register_bank_8bit BANK(


    .bank_clk(datapath_clk),

    .bank_reset(datapath_reset),

    .bank_data_in(datapath_data_in),

    .bank_kaynak_ne_icdis(datapath_kaynak_ne_icdis),

    .bank_hedef_register(datapath_hedef_register),

    .bank_kaynak_register(datapath_kaynak_register),

    .bank_load(datapath_load),

    .bank_alu_result(datapath_alu_result),

    

    .bank_r0_icindeki_deger(datapath_R0),
    .bank_r1_icindeki_deger(datapath_R1),
    .bank_r2_icindeki_deger(datapath_R2),
    .bank_r3_icindeki_deger(datapath_R3)  

);
alu_8bit ALU(


    .alu_r0_icindeki_deger(datapath_R0),
    .alu_r1_icindeki_deger(datapath_R1),
    .alu_r2_icindeki_deger(datapath_R2),
    .alu_r3_icindeki_deger(datapath_R3),

    .alu_a_secici(datapath_alu_a_secici),
    .alu_b_secici(datapath_alu_b_secici),

    .alu_islem_sec(datapath_islem_sec),

    .alu_result(datapath_alu_result)

);


endmodule