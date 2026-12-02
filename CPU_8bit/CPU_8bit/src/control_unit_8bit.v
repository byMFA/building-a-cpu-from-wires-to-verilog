module control_unit_8bit(

    input control_sonuc_controle_giden,
    input [7:0] control_alu_result,
    output reg [7:0] control_islem_result

);

always @(posedge control_sonuc_controle_giden)begin

    control_islem_result <= control_alu_result;


end

endmodule