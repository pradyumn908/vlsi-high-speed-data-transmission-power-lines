module descrambler (
    input wire clk,
    input wire rst,
    input wire data_in,
    output reg data_out
);
    reg [6:0] lfsr;
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            lfsr <= 7'b1111111;
            data_out <= 0;
        end else begin
            data_out <= data_in ^ lfsr[6] ^ lfsr[3];
            lfsr <= {lfsr[5:0], data_in ^ lfsr[6] ^ lfsr[3]};
        end
    end
endmodule
