module qpsk_modulator (
    input wire clk,
    input wire rst,
    input wire data_in,
    output reg [1:0] mod_out
);
    reg toggle;
    reg bit_buffer;

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            toggle <= 0;
            mod_out <= 0;
        end else begin
            toggle <= ~toggle;
            if (!toggle)
                bit_buffer <= data_in;
            else
                mod_out <= {bit_buffer, data_in};
        end
    end
endmodule
