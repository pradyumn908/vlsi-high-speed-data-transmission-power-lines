module tb_bpsk_modulator;
    reg clk = 0;
    reg rst;
    reg data_in;
    wire mod_out;

    bpsk_modulator uut (.clk(clk), .rst(rst), .data_in(data_in), .mod_out(mod_out));

    always #5 clk = ~clk;

    initial begin
        rst = 1; data_in = 0; #10;
        rst = 0;

        repeat (10) begin
            data_in = $random;
            #10;
        end
        $finish;
    end
endmodule
