module channel (
    input wire clk,
    input wire rst,
    input wire mod_sel,
    input wire mod_in_bpsk,
    input wire [1:0] mod_in_qpsk,
    output reg [1:0] noisy_out
);
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            noisy_out <= 0;
        end else begin
            if (mod_sel == 1'b0)
                noisy_out <= {1'b0, mod_in_bpsk ^ $random % 2}; // simulate noise for BPSK
            else
                noisy_out <= mod_in_qpsk ^ $random; // simulate noise for QPSK
        end
    end
endmodule
