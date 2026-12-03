// =============================================================================
// Testbench: tb_register_file
// Design: EduReg-8 (SCL C1D 1.2 um CMOS)
// Description: Unit testbench for 8x8-bit register file and validity tracking.
// =============================================================================

`timescale 1ns / 1ps

module tb_register_file;

    reg        clk;
    reg        rst_n;
    reg  [2:0] raddr_a;
    wire [7:0] rdata_a;
    reg  [2:0] raddr_b;
    wire [7:0] rdata_b;
    reg  [2:0] waddr;
    reg  [7:0] wdata;
    reg        wen;
    wire [7:0] reg_valid;

    integer err_count;

    register_file_8x8 u_dut (
        .clk       (clk),
        .rst_n     (rst_n),
        .raddr_a   (raddr_a),
        .rdata_a   (rdata_a),
        .raddr_b   (raddr_b),
        .rdata_b   (rdata_b),
        .waddr     (waddr),
        .wdata     (wdata),
        .wen       (wen),
        .reg_valid (reg_valid)
    );

    // Clock generator: 1 MHz (period = 1000 ns)
    always #500 clk = ~clk;

    integer i;

    initial begin
        $dumpfile("/labroot/OpenLane/designs/edureg8_c1d/verification/waveforms/tb_regfile.vcd");
        $dumpvars(0, tb_register_file);

        clk       = 0;
        rst_n     = 0;
        raddr_a   = 0;
        raddr_b   = 0;
        waddr     = 0;
        wdata     = 0;
        wen       = 0;
        err_count = 0;

        #1200;
        // Check reset state: all registers 0, all reg_valid 0
        if (reg_valid !== 8'h00) begin
            $display("ERROR: reg_valid after reset is %h (expected 00)", reg_valid);
            err_count = err_count + 1;
        end
        for (i = 0; i < 8; i = i + 1) begin
            raddr_a = i[2:0];
            #1;
            if (rdata_a !== 8'h00) begin
                $display("ERROR: R%0d after reset is %h (expected 00)", i, rdata_a);
                err_count = err_count + 1;
            end
        end

        // Release reset
        rst_n = 1;
        #1000;

        // Write unique values to each register and check validity bit update
        for (i = 0; i < 8; i = i + 1) begin
            @(posedge clk);
            waddr = i[2:0];
            wdata = 8'hA0 + i[7:0];
            wen   = 1;
            @(posedge clk);
            wen   = 0;
            #100;

            // Check validity bit
            if (reg_valid[i] !== 1'b1) begin
                $display("ERROR: reg_valid[%0d] not asserted after write", i);
                err_count = err_count + 1;
            end

            // Check read port A
            raddr_a = i[2:0];
            #10;
            if (rdata_a !== (8'hA0 + i[7:0])) begin
                $display("ERROR: R%0d read data mismatch: got %h exp %h", i, rdata_a, 8'hA0 + i[7:0]);
                err_count = err_count + 1;
            end
        end

        // Check simultaneous dual read
        raddr_a = 3'd2; // Expected A2
        raddr_b = 3'd7; // Expected A7
        #100;
        if (rdata_a !== 8'hA2 || rdata_b !== 8'hA7) begin
            $display("ERROR: Dual read mismatch: rdata_a=%h (exp A2), rdata_b=%h (exp A7)", rdata_a, rdata_b);
            err_count = err_count + 1;
        end

        // Check asynchronous reset assertion
        #500;
        rst_n = 0;
        #50;
        if (reg_valid !== 8'h00 || rdata_a !== 8'h00 || rdata_b !== 8'h00) begin
            $display("ERROR: Async reset failed to immediately clear outputs");
            err_count = err_count + 1;
        end

        #500;
        $display("=================================================================");
        $display("Register File Verification Complete!");
        $display("Total errors: %0d", err_count);
        if (err_count == 0) $display("STATUS: PASS");
        else $display("STATUS: FAIL");
        $display("=================================================================");
        $finish;
    end

endmodule
