module alu_8bit(

    input [7:0] alu_r0_icindeki_deger,
    input [7:0] alu_r1_icindeki_deger,
    input [7:0] alu_r2_icindeki_deger,
    input [7:0] alu_r3_icindeki_deger,

    input [1:0] alu_islem_sec,
    input [2:0] alu_a_secici,
    input [2:0] alu_b_secici,

    output reg [7:0] alu_result

);

reg [7:0] alu_a;
reg [7:0] alu_b;


// A için register seçiyoruz
always @(*) begin

    if (alu_a_secici == 3'b000)
        alu_a = alu_r0_icindeki_deger;

    else if (alu_a_secici == 3'b001)
        alu_a = alu_r1_icindeki_deger;

    else if (alu_a_secici == 3'b010)
        alu_a = alu_r2_icindeki_deger;

    else if (alu_a_secici == 3'b011)
        alu_a = alu_r3_icindeki_deger;

    else
        alu_a = 8'b00000000;

end


// B için register seçiyoruz
always @(*) begin

    if (alu_b_secici == 3'b000)
        alu_b = alu_r0_icindeki_deger;

    else if (alu_b_secici == 3'b001)
        alu_b = alu_r1_icindeki_deger;

    else if (alu_b_secici == 3'b010)
        alu_b = alu_r2_icindeki_deger;

    else if (alu_b_secici == 3'b011)
        alu_b = alu_r3_icindeki_deger;

    else
        alu_b = 8'b00000000;

end


// İŞLEMİ YAP
always @(*) begin

    case (alu_islem_sec)

        2'b00:
            alu_result = alu_a + alu_b;

        2'b01:
            alu_result = alu_a - alu_b;

        2'b10:
            alu_result = alu_a & alu_b;

        2'b11:
            alu_result = alu_a | alu_b;

    endcase

end

endmodule