module top_module (
    input wire clk,
    input wire rst,
    input wire mod_sel, // 0: BPSK, 1: QPSK
    output wire bpsk_out,
    output wire [1:0] qpsk_out,
    output wire [1:0] noisy_out,
    output wire received_data
);
    wire prbs_data, scrambled_data;
    wire mod_data_bpsk;
    wire [1:0] mod_data_qpsk;

    // PRBS Generator
    prbs7 prbs7_inst (
        .clk(clk),
        .rst(rst),
        .data_out(prbs_data)
    );

    // Scrambler
    scrambler scrambler_inst (
        .clk(clk),
        .rst(rst),
        .data_in(prbs_data),
        .data_out(scrambled_data)
    );

    // BPSK Modulator
    bpsk_modulator bpsk_mod_inst (
        .clk(clk),
        .rst(rst),
        .data_in(scrambled_data),
        .mod_out(mod_data_bpsk)
    );

    // QPSK Modulator
    qpsk_modulator qpsk_mod_inst (
        .clk(clk),
        .rst(rst),
        .data_in(scrambled_data),
        .mod_out(mod_data_qpsk)
    );

    assign bpsk_out = mod_data_bpsk;
    assign qpsk_out = mod_data_qpsk;

    // Channel
    channel channel_inst (
        .clk(clk),
        .rst(rst),
        .mod_sel(mod_sel),
        .mod_in_bpsk(mod_data_bpsk),
        .mod_in_qpsk(mod_data_qpsk),
        .noisy_out(noisy_out)
    );

    // Receiver
    receiver receiver_inst (
        .clk(clk),
        .rst(rst),
        .mod_sel(mod_sel),
        .noisy_in(noisy_out),
        .data_out(received_data)
    );
endmodule
