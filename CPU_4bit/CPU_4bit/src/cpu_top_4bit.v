module cpu_top_4bit(

    input top_clk,
    input top_reset,

    input top_load_r0,
    input top_load_r1,


    input [3:0] top_data_in,
    input [1:0] top_islem_sec,

    input top_islem_butonu,

    output [3:0] top_islem_result

);
// İç bağlantılar

wire [3:0] top_result_kablo;


// DATAPATH
datapath_4bit DATAPATH (
.datapath_clk(top_clk),
.datapath_reset(top_reset),
.datapath_data_in(top_data_in),
.datapath_load_R0(top_load_r0),
.datapath_load_R1(top_load_r1),
.datapath_islem_sec(top_islem_sec),
.datapath_alu_result(top_result_kablo)

);

// CONTROL UNIT
control_unit_4bit CONTROL_UNIT (

   .control_islem_butonu(top_islem_butonu),

    .control_alu_result(top_result_kablo),

    .control_islem_result(top_islem_result)


);
endmodule
