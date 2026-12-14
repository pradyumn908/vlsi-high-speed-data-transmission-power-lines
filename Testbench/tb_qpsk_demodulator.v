module tb_qpsk_demodulator;
    reg clk = 0;
    reg rst;
    reg [1:0] noisy_in;
    wire [1:0] data_out;

    qpsk_demodulator uut (
        .clk(clk),
        .rst(rst),
        .noisy_in(noisy_in),
        .data_out(data_out)
    );

    always #5 clk = ~clk;

    initial begin
        rst = 1; noisy_in = 2'b00; #10;
        rst = 0;

        repeat (10) begin
            noisy_in = $random % 4;
            #10;
        end
        $finish;
    end
endmodule
