module bpsk_demodulator (
    input wire clk,
    input wire rst,
    input wire noisy_in,
    output reg data_out
);
    always @(posedge clk or posedge rst) begin
        if (rst)
            data_out <= 0;
        else
            data_out <= (noisy_in == 1'b1);
    end
endmodule
