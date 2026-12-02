module register_bank_8bit(
    
    input bank_clk,
    input bank_reset,

    input [7:0] bank_data_in,

    input [1:0]bank_kaynak_ne_icdis, // kaynak register mı  dışarısı mı (dışarısı = data_in )  YOKSA ALU SONUCU MU
    input [2:0] bank_hedef_register,//hangi registera veri yükleyeceğim
    input [2:0] bank_kaynak_register , // hangi registerdan veri alacağız bank_data_sec_icdis eğer 1 olursa registerdan alacağız
    input bank_load, // duruma göre veriyi tek tuşla atacağız ya dışarıdan ya da içeriden

    input [7:0] bank_alu_result,

    output [7:0] bank_r0_icindeki_deger,
    output [7:0] bank_r1_icindeki_deger,
    output [7:0] bank_r2_icindeki_deger,
    output [7:0] bank_r3_icindeki_deger

    

);

reg bank_load_r0;
reg bank_load_r1;
reg bank_load_r2;
reg bank_load_r3;

reg [7:0] bank_yazilacak_veri;


// HEDEF registeri seçiyoruz
always @(*) begin

    bank_load_r0 = 0;
    bank_load_r1 = 0;
    bank_load_r2 = 0;
    bank_load_r3 = 0;

    if (bank_load) begin

        if (bank_hedef_register == 3'b000)
            bank_load_r0 = 1;

        else if (bank_hedef_register == 3'b001)
            bank_load_r1 = 1;

        else if (bank_hedef_register == 3'b010)
            bank_load_r2 = 1;

        else if (bank_hedef_register == 3'b011)
            bank_load_r3 = 1;

    end

end

always @(*) begin

    if (bank_kaynak_ne_icdis == 2'b00)
        bank_yazilacak_veri = bank_data_in;

    else if (bank_kaynak_ne_icdis == 2'b01) begin

        if (bank_kaynak_register == 3'b000)
            bank_yazilacak_veri = bank_r0_icindeki_deger;

        else if (bank_kaynak_register == 3'b001)
            bank_yazilacak_veri = bank_r1_icindeki_deger;

        else if (bank_kaynak_register == 3'b010)
            bank_yazilacak_veri = bank_r2_icindeki_deger;

        else if (bank_kaynak_register == 3'b011)
            bank_yazilacak_veri = bank_r3_icindeki_deger;

        else
            bank_yazilacak_veri = 8'b00000000;

    end

    else if (bank_kaynak_ne_icdis == 2'b10)
        bank_yazilacak_veri = bank_alu_result;

    else
        bank_yazilacak_veri = 8'b00000000;

end

register_8bit R0(

    .registerin_clocku(bank_clk),
    .registerin_reset(bank_reset),
    .registerin_load(bank_load_r0),
    .registerin_data_in(bank_yazilacak_veri),
    .registerin_data_out(bank_r0_icindeki_deger)

);
register_8bit R1(

    .registerin_clocku(bank_clk),
    .registerin_reset(bank_reset),
    .registerin_load(bank_load_r1),
    .registerin_data_in(bank_yazilacak_veri),
    .registerin_data_out(bank_r1_icindeki_deger)

);
register_8bit R2(

    .registerin_clocku(bank_clk),
    .registerin_reset(bank_reset),
    .registerin_load(bank_load_r2),
    .registerin_data_in(bank_yazilacak_veri),
    .registerin_data_out(bank_r2_icindeki_deger)

);
register_8bit R3(

    .registerin_clocku(bank_clk),
    .registerin_reset(bank_reset),
    .registerin_load(bank_load_r3),
    .registerin_data_in(bank_yazilacak_veri),
    .registerin_data_out(bank_r3_icindeki_deger)

);

endmodule