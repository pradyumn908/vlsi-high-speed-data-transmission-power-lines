module receiver (
    input wire clk,
    input wire rst,
    input wire [1:0] noisy_in,
    input wire mod_sel,
    output wire data_out
);
    wire bpsk_out;
    wire [1:0] qpsk_out;
    wire demodulated;

    bpsk_demodulator bpsk_d (
        .clk(clk),
        .rst(rst),
        .noisy_in(noisy_in[0]),
        .data_out(bpsk_out)
    );

    qpsk_demodulator qpsk_d (
        .clk(clk),
        .rst(rst),
        .noisy_in(noisy_in),
        .data_out(qpsk_out)
    );

    assign demodulated = (mod_sel == 1'b0) ? bpsk_out : qpsk_out[0];

    wire descrambled;
    descrambler descrambler_inst (
        .clk(clk),
        .rst(rst),
        .data_in(demodulated),
        .data_out(descrambled)
    );

    data_sink sink (
        .clk(clk),
        .rst(rst),
        .data_in(descrambled),
        .data_out(data_out)
    );
endmodule
