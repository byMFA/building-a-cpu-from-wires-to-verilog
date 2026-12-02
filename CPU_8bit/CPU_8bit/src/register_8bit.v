module register_8bit(
    input registerin_clocku,
    input registerin_reset,
    input registerin_load,
    input [7:0] registerin_data_in,
    output reg [7:0] registerin_data_out

);


always @(posedge registerin_clocku) begin
    
    if(registerin_reset)
        registerin_data_out <= 8'b00000000;
    else if (registerin_load)
        registerin_data_out <= registerin_data_in;
end

endmodule
