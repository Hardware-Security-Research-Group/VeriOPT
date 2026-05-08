// Configurable Parallel Shift-and-Add Integer Multiplier
// Module: shift_add_mult
// Parameters: WIDTH (bit width of operands), PARALLEL_OPS (number of bits processed per cycle), SIGNED (support for signed operation)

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

    // FSM States
    typedef enum reg [1:0] {
        IDLE = 2'b00,
        LOAD = 2'b01,
        COMPUTE = 2'b10,
        DONE = 2'b11
    } state_t;
    state_t state;

    // Internal Registers
    reg [2*WIDTH-1:0] accumulator; // Accumulator for result
    reg [WIDTH-1:0] cycle_count; // Counter for cycles
    reg [2*WIDTH-1:0] A_extended, B_extended; // Extended operands for signed operations
    reg [2*WIDTH-1:0] partial_sum[0:PARALLEL_OPS-1]; // Array for partial sums

    // Step 2: FSM Logic
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Reset all signals
            state <= IDLE;
            accumulator <= 0;
            cycle_count <= 0;
            valid_out <= 0;
            done <= 0;
            busy <= 0;
            result <= 0;
        end else begin
            case (state)
                IDLE: begin
                    // Wait for start signal
                    if (start && valid_in) begin
                        state <= LOAD;
                        busy <= 1;
                        done <= 0; // Reset done signal for new operation
                    end
                end
                LOAD: begin
                    // Correct Operand Extension Using signed_mode
                    A_extended <= signed_mode ? {{(WIDTH){A[WIDTH-1]}}, A} : {{WIDTH{1'b0}}, A};
                    B_extended <= signed_mode ? {{(WIDTH){B[WIDTH-1]}}, B} : {{WIDTH{1'b0}}, B};
                    accumulator <= 0;
                    cycle_count <= 0;
                    state <= COMPUTE;
                end
                COMPUTE: begin
                    // Compute partial sums
                    integer i;
                    reg [2*WIDTH-1:0] sum;
                    sum = 0;
                    for (i = 0; i < PARALLEL_OPS; i = i + 1) begin
                        if (B_extended[i + cycle_count * PARALLEL_OPS]) begin
                            partial_sum[i] <= A_extended << (i + cycle_count * PARALLEL_OPS);
                        end else begin
                            partial_sum[i] <= 0;
                        end
                    end
                    
                    // Accumulate partial sums
                    for (i = 0; i < PARALLEL_OPS; i = i + 1) begin
                        sum = sum + partial_sum[i];
                    end
                    accumulator <= accumulator + sum; // Update Accumulator with Partial Sums
                    
                    // Increment cycle count and check condition
                    if (cycle_count < (WIDTH / PARALLEL_OPS) - 1) begin
                        cycle_count <= cycle_count + 1;
                    end else begin
                        state <= DONE;
                        busy <= 0;
                        done <= 1;
                    end
                end
                DONE: begin
                    // Assign outputs
                    result <= accumulator;
                    valid_out <= 1;
                    state <= IDLE;
                end
            endcase
        end
    end

endmodule