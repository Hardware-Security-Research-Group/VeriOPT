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
    reg [WIDTH-1:0] A_extended, B_extended; // Extended operands for signed operations
    reg [PARALLEL_OPS-1:0][WIDTH-1:0] partial_sum; // Array for partial sums
    reg [WIDTH-1:0] shifted_B; // Shifted version of B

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
        end else begin
            case (state)
                IDLE: begin
                    // Step 2: Wait for start signal
                    if (start && valid_in) begin
                        state <= LOAD;
                        busy <= 1;
                    end
                end
                LOAD: begin
                    // Step 4: Load and initialize operands
                    A_extended <= SIGNED ? {{(WIDTH){A[WIDTH-1]}}, A} : A;
                    B_extended <= SIGNED ? {{(WIDTH){B[WIDTH-1]}}, B} : B;
                    accumulator <= 0;
                    cycle_count <= 0;
                    state <= COMPUTE;
                end
                COMPUTE: begin
                    // Step 4: Compute partial sums
                    for (integer i = 0; i < PARALLEL_OPS; i = i + 1) begin
                        if (B_extended[i]) begin
                            partial_sum[i] <= A_extended << i;
                        end else begin
                            partial_sum[i] <= 0;
                        end
                    end
                    // Step 6: Update accumulator
                    for (integer i = 0; i < PARALLEL_OPS; i = i + 1) begin
                        accumulator <= accumulator + partial_sum[i];
                    end
                    // Step 5: Increment cycle count and check condition
                    cycle_count <= cycle_count + 1;
                    if (cycle_count == (WIDTH / PARALLEL_OPS) - 1) begin
                        state <= DONE;
                    end
                end
                DONE: begin
                    // Step 7: Assign outputs
                    result <= accumulator;
                    valid_out <= 1;
                    done <= 1;
                    busy <= 0;
                    state <= IDLE;
                end
            endcase
        end
    end

endmodule