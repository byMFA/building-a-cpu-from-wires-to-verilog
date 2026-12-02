module alu_4bit(
    input [3:0] alu_a,
    input [3:0] alu_b,
    input [1:0] alu_islem_sec,
    output reg [3:0] alu_result
);

always @(*) begin

    case (alu_islem_sec)

    2'b00:
    alu_result= alu_a + alu_b;

    2'b01:
    alu_result= alu_a - alu_b;

    2'b10:
    alu_result= alu_a & alu_b;

    2'b11:
    alu_result= alu_a | alu_b;


    endcase

end

endmodule

