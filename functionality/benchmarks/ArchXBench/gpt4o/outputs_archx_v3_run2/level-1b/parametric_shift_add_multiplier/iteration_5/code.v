module shift_add_mult #(
    parameter WIDTH = 16,
    parameter PARALLEL_OPS = 1,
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

    // Step 1: Parameter and Signal Declarations
    reg [1:0] state;
    reg [$clog2(WIDTH/PARALLEL_OPS):0] counter;
    reg [2*WIDTH-1:0] accumulator;
    reg [PARALLEL_OPS-1:0] current_bits;
    reg [WIDTH-1:0] A_extended, B_extended;
    reg [2*WIDTH-1:0] partial_sum;
    integer i;  // Loop variable for shift-and-add operations

    // Step 2: FSM State Definitions
    localparam IDLE = 2'd0, LOAD = 2'd1, SHIFT_ADD = 2'd2, DONE = 2'd3;

    // Step 3: Operand Extension and Reset Initialization
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            state <= IDLE;
            valid_out <= 0;
            done <= 0;
            busy <= 0;
            accumulator <= 0;  // Ensure accumulator is reset
            counter <= 0;      // Ensure counter is reset
            result <= 0;       // Ensure result is reset
        end else begin
            case (state)
                // Step 4: FSM Implementation: IDLE State
                IDLE: begin
                    if (start && valid_in) begin
                        busy <= 1; // Set busy when starting
                        counter <= 0;
                        accumulator <= 0; // Reset accumulator when starting
                        state <= LOAD;
                    end else begin
                        busy <= 0; // Not busy in IDLE unless starting
                    end
                end

                // Step 4: FSM Implementation: LOAD State
                LOAD: begin
                    if (signed_mode) begin
                        A_extended <= {{(WIDTH){A[WIDTH-1]}}, A};
                        B_extended <= {{(WIDTH){B[WIDTH-1]}}, B};
                    end else begin
                        A_extended <= {{(WIDTH){1'b0}}, A};
                        B_extended <= {{(WIDTH){1'b0}}, B};
                    end
                    state <= SHIFT_ADD;
                end

                // Step 4: FSM Implementation: SHIFT_ADD State
                SHIFT_ADD: begin
                    busy <= 1; // Remain busy during SHIFT_ADD
                    current_bits <= B_extended[PARALLEL_OPS-1:0];
                    B_extended <= B_extended >> PARALLEL_OPS;
                    
                    // Step 5: Correct Partial Product Accumulation
                    partial_sum <= 0;  // Reset partial_sum at the start of each cycle
                    for (i = 0; i < PARALLEL_OPS; i = i + 1) begin
                        if (current_bits[i])
                            partial_sum <= partial_sum + (A_extended << i);
                    end
                    accumulator <= accumulator + partial_sum;  // Accumulate partial sums

                    counter <= counter + 1;
                    if (counter == (WIDTH / PARALLEL_OPS)) begin
                        state <= DONE;
                        done <= 1; // Mark as done
                        valid_out <= 1; // Output is valid
                    end
                end

                // Step 4: FSM Implementation: DONE State
                DONE: begin
                    result <= accumulator;
                    busy <= 0; // Clear busy when done
                    state <= IDLE;
                    valid_out <= 0; // Clear valid_out after result is taken
                end
            endcase
        end
    end

endmodule