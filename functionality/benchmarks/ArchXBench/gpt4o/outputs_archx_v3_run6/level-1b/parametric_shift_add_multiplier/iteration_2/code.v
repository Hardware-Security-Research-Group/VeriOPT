`timescale 1ns/1ns

module shift_add_mult #(
    parameter WIDTH = 16,
    parameter PARALLEL_OPS = 4,
    parameter SIGNED = 1
) (
    input clk,
    input rst,
    input start,
    input valid_in,
    input [WIDTH-1:0] A,
    input [WIDTH-1:0] B,
    input signed_mode,
    output reg [2*WIDTH-1:0] result,
    output reg valid_out,
    output reg done,
    output reg busy
);

    // FSM states
    localparam IDLE = 2'd0, LOAD = 2'd1, COMPUTE = 2'd2, COMPLETE = 2'd3;
    
    // Registers and wires
    reg [2*WIDTH-1:0] accumulator;
    reg [WIDTH-1:0] multiplicand;
    reg [WIDTH-1:0] multiplier;
    reg [1:0] fsm_state, next_fsm_state;
    reg [WIDTH-1:0] count;
    reg [PARALLEL_OPS-1:0] current_bits;
    reg [2*WIDTH-1:0] partial_sum[PARALLEL_OPS-1:0];
    reg carry[PARALLEL_OPS:0]; // carry array for parallel operations
    
    integer i;

    // Step 1: FSM Definition
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            fsm_state <= IDLE;
        end else begin
            fsm_state <= next_fsm_state;
        end
    end
    
    // FSM Next State Logic and Control Logic
    always @(*) begin
        case (fsm_state)
            IDLE: begin
                busy = 0;
                valid_out = 0;
                done = 0;
                if (start && valid_in) begin
                    next_fsm_state = LOAD;
                end else begin
                    next_fsm_state = IDLE;
                end
            end
            LOAD: begin
                busy = 1;
                next_fsm_state = COMPUTE;
            end
            COMPUTE: begin
                if (count == 0) begin
                    next_fsm_state = COMPLETE;
                end else begin
                    next_fsm_state = COMPUTE;
                end
            end
            COMPLETE: begin
                busy = 0;
                valid_out = 1;
                done = 1;
                next_fsm_state = IDLE;
            end
            default: next_fsm_state = IDLE;
        endcase
    end

    // Step 2: Input Handling
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            multiplier <= 0;
            multiplicand <= 0;
            count <= 0;
        end else if (fsm_state == LOAD) begin
            multiplicand <= A;
            multiplier <= B;
            if (SIGNED && signed_mode) begin
                // Handle sign extension for signed multiplication
                multiplicand <= $signed(A);
                multiplier <= $signed(B);
            end
            count <= WIDTH / PARALLEL_OPS;
            accumulator <= 0;
        end
    end
    
    // Step 3 and 4: Parallel Addition and Shifting, Accumulator Logic
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            accumulator <= 0;
            for (i = 0; i < PARALLEL_OPS; i = i + 1) begin
                carry[i] <= 0;
            end
        end else if (fsm_state == COMPUTE) begin
            reg [2*WIDTH-1:0] temp_acc;
            temp_acc = accumulator;
            for (i = 0; i < PARALLEL_OPS; i = i + 1) begin
                current_bits[i] = multiplier[i];
                if (current_bits[i]) begin
                    // Perform parallel addition using shift for each bit in current_bits
                    partial_sum[i] = (multiplicand << (i + PARALLEL_OPS * (WIDTH/PARALLEL_OPS - count)));
                    {carry[i+1], temp_acc} = temp_acc + partial_sum[i] + carry[i];
                end
            end
            accumulator = temp_acc;
            // Shift multiplier by PARALLEL_OPS bits
            multiplier = multiplier >> PARALLEL_OPS;
            count = count - 1;
        end
    end

    // Step 6: Output Logic
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            result <= 0;
        end else if (fsm_state == COMPLETE) begin
            result <= accumulator;
        end
    end

endmodule