module tb_top_module;
    reg clk, rst, mod_sel;
    wire bpsk_out;
    wire [1:0] qpsk_out;
    wire [1:0] noisy_out;
    wire received_data;

    top_module uut (
        .clk(clk),
        .rst(rst),
        .mod_sel(mod_sel),
        .bpsk_out(bpsk_out),
        .qpsk_out(qpsk_out),
        .noisy_out(noisy_out),
        .received_data(received_data)
    );

    always #5 clk = ~clk;

    initial begin
        clk = 0;
        rst = 1;
        mod_sel = 0;  // Start with BPSK
        #20 rst = 0;
        #200 mod_sel = 1; // Switch to QPSK
        #200 $finish;
    end
endmodule
