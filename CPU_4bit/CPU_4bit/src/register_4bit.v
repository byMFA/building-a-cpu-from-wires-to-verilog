module register_4bit(
    input registerin_clocku,
    input registerin_reset,
    input registerin_load,
    input [3:0] registerin_data_in,
    output reg [3:0] registerin_data_out

);


always @(posedge registerin_clocku) begin
    
    if(registerin_reset)
        registerin_data_out <= 4'b0000;
    else if (registerin_load)
        registerin_data_out <= registerin_data_in;
    end

endmodule
    

