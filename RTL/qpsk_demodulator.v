module qpsk_demodulator (
    input wire clk,
    input wire rst,
    input wire [1:0] noisy_in,
    output reg [1:0] data_out
);
    always @(posedge clk or posedge rst) begin
        if (rst)
            data_out <= 2'b00;
        else
            data_out <= noisy_in;
    end
endmodule
