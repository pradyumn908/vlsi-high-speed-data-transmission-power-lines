module prbs7 (
    input wire clk,
    input wire rst,
    output reg data_out
);
    reg [6:0] lfsr;

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            lfsr <= 7'b1111111;
        end else begin
            lfsr <= {lfsr[5:0], lfsr[6] ^ lfsr[5]};
        end
    end

    always @(*) begin
        data_out = lfsr[6];
    end
endmodule
