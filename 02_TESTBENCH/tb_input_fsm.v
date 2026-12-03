// =============================================================================
// Testbench: tb_input_fsm
// Design: EduReg-8 (SCL C1D 1.2 um CMOS)
// Description: Unit testbench for debounce, button synchronizer, and FSM.
// =============================================================================

`timescale 1ns / 1ps

module tb_input_fsm;

    reg        clk;
    reg        rst_n;
    reg        btn_in;
    reg  [3:0] entry;

    wire       btn_debounced;
    wire       btn_pulse;

    // FSM signals
    wire       needs_src_a;
    wire       needs_src_b;
    wire       needs_dest;
    wire       needs_immediate;
    wire       reg_write_en;
    wire       is_nop;
    wire       is_cmp;
    wire       is_read;
    wire       is_clr;

    wire [3:0] opcode_reg;
    wire [2:0] src_a_reg;
    wire [2:0] src_b_reg;
    wire [2:0] dest_reg;
    wire [7:0] immediate_reg;
    wire       exec_pulse;
    wire       busy;
    wire       error;
    wire [2:0] current_step_id;
    wire [4:0] step_active;
    wire [4:0] step_done;

    integer err_count;

    // Instantiate debounce with small cycle count for fast simulation
    synchronizer_debounce #(
        .DEBOUNCE_CYCLES(4)
    ) u_deb (
        .clk           (clk),
        .rst_n         (rst_n),
        .btn_in        (btn_in),
        .btn_debounced (btn_debounced),
        .btn_pulse     (btn_pulse)
    );

    instruction_decoder u_dec (
        .opcode          (opcode_reg),
        .needs_src_a     (needs_src_a),
        .needs_src_b     (needs_src_b),
        .needs_dest      (needs_dest),
        .needs_immediate (needs_immediate),
        .reg_write_en    (reg_write_en),
        .is_nop          (is_nop),
        .is_cmp          (is_cmp),
        .is_read         (is_read),
        .is_clr          (is_clr)
    );

    instruction_fsm u_fsm (
        .clk             (clk),
        .rst_n           (rst_n),
        .load_event      (btn_pulse),
        .entry_in        (entry),
        .needs_src_a     (needs_src_a),
        .needs_src_b     (needs_src_b),
        .needs_dest      (needs_dest),
        .needs_immediate (needs_immediate),
        .is_cmp          (is_cmp),
        .is_read         (is_read),
        .opcode_reg      (opcode_reg),
        .src_a_reg       (src_a_reg),
        .src_b_reg       (src_b_reg),
        .dest_reg        (dest_reg),
        .immediate_reg   (immediate_data),
        .exec_pulse      (exec_pulse),
        .busy            (busy),
        .error           (error),
        .current_step_id (current_step_id),
        .step_active     (step_active),
        .step_done       (step_done)
    );

    wire [7:0] immediate_data;

    // Clock generator: 1 MHz
    always #500 clk = ~clk;

    // Task to simulate physical button press with bouncing
    task press_load;
        begin
            // Bouncing on press
            btn_in = 1; #200; btn_in = 0; #100;
            btn_in = 1; #300; btn_in = 0; #100;
            btn_in = 1;
            // Hold high longer than debounce period (4 cycles = 4000 ns)
            #8000;
            // Bouncing on release
            btn_in = 0; #200; btn_in = 1; #100;
            btn_in = 0;
            #8000;
        end
    endtask

    initial begin
        $dumpfile("/labroot/OpenLane/designs/edureg8_c1d/verification/waveforms/tb_input_fsm.vcd");
        $dumpvars(0, tb_input_fsm);

        clk       = 0;
        rst_n     = 0;
        btn_in    = 0;
        entry     = 4'h0;
        err_count = 0;

        #2000;
        rst_n = 1;
        #2000;

        $display("Testing FSM Sequence: LDI R3, #8'h5A...");
        // 1. Enter LDI opcode (0x1)
        entry = 4'h1;
        press_load();

        // 2. Enter Dest R3 (0x3)
        entry = 4'h3;
        press_load();

        // 3. Enter Data High (0x5)
        entry = 4'h5;
        press_load();

        // 4. Enter Data Low (0xA)
        entry = 4'hA;
        press_load();

        #3000;
        if (dest_reg !== 3'd3 || immediate_data !== 8'h5A) begin
            $display("ERROR: LDI field capture mismatch: dest=%0d imm=%h (exp 3, 5A)", dest_reg, immediate_data);
            err_count = err_count + 1;
        end

        $display("Testing Address Error Detection: MSB=1 on register address...");
        // Enter ADD opcode (0x3)
        entry = 4'h3;
        press_load();

        // Enter invalid SRC_A with ENTRY[3]=1 (e.g. 4'h9)
        entry = 4'h9;
        press_load();

        #2000;
        if (!error) begin
            $display("ERROR: Invalid address ENTRY[3]=1 did not trigger ERROR output!");
            err_count = err_count + 1;
        end else begin
            $display("SUCCESS: Address error correctly asserted ERROR output!");
        end

        // Clear error by pressing LOAD
        entry = 4'h0; // NOP
        press_load();
        #2000;
        if (error) begin
            $display("ERROR: ERROR output not cleared after recovery LOAD");
            err_count = err_count + 1;
        end

        $display("=================================================================");
        $display("Input FSM & Debounce Verification Complete!");
        $display("Total errors: %0d", err_count);
        if (err_count == 0) $display("STATUS: PASS");
        else $display("STATUS: FAIL");
        $display("=================================================================");
        $finish;
    end

endmodule
