`timescale 1ns / 1ps

module tb_ldpc_encoder;

    reg        clk;
    reg        rst_n;
    reg        valid_in;
    reg  [4:0] data_in;
    wire       valid_out;
    wire [9:0] codeword_out;

    // Instantiate Device Under Test (DUT)
    ldpc_encoder dut (
        .clk(clk),
        .rst_n(rst_n),
        .valid_in(valid_in),
        .data_in(data_in),
        .valid_out(valid_out),
        .codeword_out(codeword_out)
    );

    // 100MHz clock (period = 10ns)
    always #5 clk = ~clk;

    initial begin
        // 1. Initialize
        clk      = 0;
        rst_n    = 0;
        valid_in = 0;
        data_in  = 5'b00000;

        // 2. Reset sequence
        #20;
        rst_n = 1;
        #10;

        // 3. Send input: u = 11001
        @(posedge clk);
        valid_in <= 1'b1;
        data_in  <= 5'b11001;

        @(posedge clk);
        valid_in <= 1'b0;

        // 4. Wait for encoder to output the codeword
        wait(valid_out == 1'b1);
        #1; // Allow output registers to settle

        $display("\n==================================================");
        $display("INPUT DATA     : %b (u1=1, u2=1, u3=0, u4=0, u5=1)", data_in);
        $display("OUTPUT CODEWORD: %b", codeword_out);
        $display("PARITY BITS    : %b (Expected: 01010)", codeword_out[4:0]);
        
        if (codeword_out == 10'b11001_01010) begin
            $display(">>> TEST PASSED SUCCESSFULLY! <<<");
        end else begin
            $display(">>> TEST FAILED! <<<");
        end
        $display("==================================================\n");

        #30;
        $finish;
    end

endmodule