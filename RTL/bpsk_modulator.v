module bpsk_modulator (
    input wire clk,
    input wire rst,
    input wire data_in,
    output reg mod_out
);
    always @(posedge clk or posedge rst) begin
        if (rst)
            mod_out <= 0;
        else
            mod_out <= data_in;
    end
endmodule
