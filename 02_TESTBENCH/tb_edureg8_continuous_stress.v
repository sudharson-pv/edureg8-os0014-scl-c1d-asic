// =============================================================================
// Testbench: tb_edureg8_continuous_stress
// Design: EduReg-8 (SCL C1D 1.2 um CMOS)
// Description: Continuous-loop dynamic stress testbench designed to evaluate
//              maximum empirical switching activity across all 26 functional
//              outputs and provide empirical evidence for dynamic power modeling.
// =============================================================================

`timescale 1ns / 1ps

module tb_edureg8_continuous_stress;

    reg        clk;
    reg        rst_n;
    reg        load;
    reg  [3:0] entry;

    wire [7:0] reg_valid;
    wire [7:0] led_data;
    wire [4:0] step;
    wire       busy;
    wire       zero;
    wire       carry;
    wire       overflow;
    wire       error;

    // Instantiate DUT with accelerated debounce and blink for continuous stress
    edureg8_top #(
        .DEBOUNCE_CYCLES(4),
        .BLINK_CYCLES(8)
    ) u_dut (
        .CLK        (clk),
        .RESET_N    (rst_n),
        .LOAD       (load),
        .ENTRY      (entry),
        .REG_VALID  (reg_valid),
        .LED_DATA   (led_data),
        .STEP       (step),
        .BUSY       (busy),
        .ZERO       (zero),
        .CARRY      (carry),
        .OVERFLOW   (overflow),
        .ERROR      (error)
    );

    // 1.0 MHz Clock Generation (1000 ns period)
    always #500 clk = ~clk;

    // Task to load 4-bit field with debounce pulse
    task load_field;
        input [3:0] val;
        begin
            entry = val;
            #1000;
            load = 1;
            #5000; // 5 clock cycles (exceeds DEBOUNCE_CYCLES=4)
            load = 0;
            #5000; // 5 clock cycles recovery
        end
    endtask

    // Instruction helper tasks
    task exec_ldi;
        input [2:0] dest;
        input [7:0] imm;
        begin
            load_field(4'h1);         // Opcode LDI
            load_field({1'b0, dest}); // Destination Register
            load_field(imm[7:4]);     // Immediate High Nibble
            load_field(imm[3:0]);     // Immediate Low Nibble
            #2000;                    // Execution & settling
        end
    endtask

    task exec_alu_3op;
        input [3:0] op;
        input [2:0] src_a;
        input [2:0] src_b;
        input [2:0] dest;
        begin
            load_field(op);
            load_field({1'b0, src_a});
            load_field({1'b0, src_b});
            load_field({1'b0, dest});
            #2000;
        end
    endtask

    task exec_alu_2op;
        input [3:0] op;
        input [2:0] src_a;
        input [2:0] dest;
        begin
            load_field(op);
            load_field({1'b0, src_a});
            load_field({1'b0, dest});
            #2000;
        end
    endtask

    integer loop_idx;

    initial begin
        $dumpfile("/labroot/OpenLane/designs/edureg8_c1d_padframe_repair_5mm/verification/waveforms/edureg8_continuous_stress.vcd");
        $dumpvars(0, tb_edureg8_continuous_stress);

        clk   = 0;
        rst_n = 0;
        load  = 0;
        entry = 4'h0;

        $display("=================================================================");
        $display("Starting EduReg-8 Continuous-Loop Dynamic Stress Simulation");
        $display("=================================================================");

        // 1. Reset Phase (3.0 us)
        #3000;
        rst_n = 1;
        #2000;

        // 2. Register Initialization (R0 through R7 with alternating patterns)
        $display("[STRESS] Initializing R0-R7 with bit-stress patterns...");
        exec_ldi(3'd0, 8'hAA); // 10101010
        exec_ldi(3'd1, 8'h55); // 01010101
        exec_ldi(3'd2, 8'hFF); // 11111111
        exec_ldi(3'd3, 8'h00); // 00000000
        exec_ldi(3'd4, 8'hCC); // 11001100
        exec_ldi(3'd5, 8'h33); // 00110011
        exec_ldi(3'd6, 8'h0F); // 00001111
        exec_ldi(3'd7, 8'hF0); // 11110000

        // 3. Continuous Execution Loop: 50 Iterations of 8-Op Sequence (400 instructions)
        $display("[STRESS] Executing 400 continuous back-to-back ALU instructions...");
        for (loop_idx = 0; loop_idx < 50; loop_idx = loop_idx + 1) begin
            exec_alu_3op(4'h3, 3'd0, 3'd1, 3'd2); // ADD R2 = R0 + R1
            exec_alu_3op(4'h7, 3'd2, 3'd4, 3'd5); // XOR R5 = R2 ^ R4
            exec_alu_3op(4'h4, 3'd5, 3'd6, 3'd7); // SUB R7 = R5 - R6
            exec_alu_2op(4'h8, 3'd7, 3'd0);       // NOT R0 = ~R7
            exec_alu_2op(4'hB, 3'd0, 3'd1);       // SHL R1 = R0 << 1
            exec_alu_2op(4'hC, 3'd1, 3'd3);       // SHR R3 = R1 >> 1
            exec_alu_2op(4'h9, 3'd3, 3'd4);       // INC R4 = R3 + 1
            exec_alu_2op(4'hA, 3'd4, 3'd6);       // DEC R6 = R4 - 1
        end

        #10000;
        $display("=================================================================");
        $display("Continuous-Loop Dynamic Stress Simulation Complete.");
        $display("=================================================================");
        $finish;
    end

endmodule

