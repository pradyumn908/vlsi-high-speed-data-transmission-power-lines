module tb_qpsk_modulator;
    reg clk = 0;
    reg rst;
    reg [1:0] data_in;
    wire [1:0] mod_out;

    qpsk_modulator uut (
        .clk(clk),
        .rst(rst),
        .data_in(data_in),
        .mod_out(mod_out)
    );

    always #5 clk = ~clk;

    initial begin
        rst = 1; data_in = 2'b00; #10;
        rst = 0;

        repeat (10) begin
            data_in = $random % 4;
            #10;
        end
        $finish;
    end
endmodule
