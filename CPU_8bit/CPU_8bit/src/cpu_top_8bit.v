module cpu_top_8bit(

    input top_clk,
    input top_reset,
    input [1:0]top_kaynak_ne_icdis,
    input [2:0]top_hedef_register,
    input [2:0]top_kaynak_register,
    input top_load,
    input top_sonuc_controle_giden,
    input [2:0] top_alu_a_secici,
    input [2:0] top_alu_b_secici,


    input [7:0] top_data_in,
    input [1:0] top_islem_sec,

    

    output [7:0] top_islem_result

);
// İç bağlantılar
wire [7:0] top_result_kablo;


// 
datapath_8bit DATAPATH (
.datapath_clk(top_clk),
.datapath_reset(top_reset),
.datapath_data_in(top_data_in),
.datapath_kaynak_ne_icdis(top_kaynak_ne_icdis),
.datapath_hedef_register(top_hedef_register),
.datapath_load(top_load),
.datapath_islem_sec(top_islem_sec),
.datapath_alu_result(top_result_kablo),
.datapath_kaynak_register(top_kaynak_register),
.datapath_alu_a_secici(top_alu_a_secici),
.datapath_alu_b_secici(top_alu_b_secici)

);

// CONTROL UNIT
control_unit_8bit CONTROL_UNIT (
.control_sonuc_controle_giden(top_sonuc_controle_giden),

.control_alu_result(top_result_kablo),

.control_islem_result(top_islem_result) // bu sefer outputları bağladık
// sadece inputlar bağlanıyor zannediiyordum halbuki burada
//dümdüz bağlantı yapıyoruz aslında 

);
endmodule
