module control_unit_4bit(

    input control_islem_butonu,
    input [3:0] control_alu_result,
    output reg [3:0] control_islem_result

);

always @(*) begin

    if (control_islem_butonu)
        control_islem_result = control_alu_result;
    else
        control_islem_result = 4'b0000;

end

endmodule