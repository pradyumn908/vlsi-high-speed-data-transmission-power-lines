`timescale 1ns/1ps
module tb_prbs7;
    reg clk, rst;
    wire data_out;

    prbs7 uut (
        .clk(clk),
        .rst(rst),
        .data_out(data_out)
    );

    always #5 clk = ~clk;

    initial begin
        $dumpfile("prbs7.vcd"); // For waveform output
        $dumpvars(0, tb_prbs7);

        clk = 0;
        rst = 1;
        #10 rst = 0;

        #200 $finish;
    end
endmodule
