module register_bank(
    
input bank_clk,
input bank_reset,
input bank_load_R0,
input bank_load_R1,
input [3:0] bank_data_in,

output [3:0] bank_r0,
output [3:0] bank_r1

);

register_4bit R0(

    .registerin_clocku(bank_clk),
    .registerin_reset(bank_reset),
    .registerin_load(bank_load_R0),
    .registerin_data_in(bank_data_in),
    .registerin_data_out(bank_r0)

);

register_4bit R1(

    .registerin_clocku(bank_clk),
    .registerin_reset(bank_reset),
    .registerin_load(bank_load_R1),
    .registerin_data_in(bank_data_in),
    .registerin_data_out(bank_r1)

);

register_4bit R2(

    .registerin_clocku(bank_clk),
    .registerin_reset(bank_reset),
    .registerin_load(bank_load_R1),
    .registerin_data_in(bank_data_in),
    .registerin_data_out(bank_r1)

);
endmodule





