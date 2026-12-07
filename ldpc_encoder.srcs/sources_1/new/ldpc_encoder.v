`timescale 1ns / 1ps
module ldpc_encoder (
    input  wire       clk,          // Clock
    input  wire       rst_n,        // Active-low asynchronous reset
    input  wire       valid_in,     // High when input data is ready
    input  wire [4:0] data_in,      // 5-bit input: {u1, u2, u3, u4, u5}
    output reg        valid_out,    // High when codeword is ready
    output reg  [9:0] codeword_out  // 10-bit output: {u1..u5, p1..p5}
);

    // Compute parity combinationally
    wire [4:0] parity;
    assign parity[4] = data_in[4] ^ data_in[3]; // p1 = u1 ^ u2
    assign parity[3] = data_in[3] ^ data_in[2]; // p2 = u2 ^ u3
    assign parity[2] = data_in[2] ^ data_in[1]; // p3 = u3 ^ u4
    assign parity[1] = data_in[1] ^ data_in[0]; // p4 = u4 ^ u5
    assign parity[0] = data_in[0] ^ data_in[4]; // p5 = u5 ^ u1

    // Register outputs on clock edge
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            valid_out    <= 1'b0;
            codeword_out <= 10'd0;
        end else begin
            valid_out <= valid_in;
            if (valid_in) begin
                codeword_out <= {data_in, parity}; // Output: {Data, Parity}
            end
        end
    end

endmodule
