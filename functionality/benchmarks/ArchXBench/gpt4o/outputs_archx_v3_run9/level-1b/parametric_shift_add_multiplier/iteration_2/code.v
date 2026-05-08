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

    // State definitions for FSM
    localparam IDLE = 2'd0,
               LOAD = 2'd1,
               COMPUTE = 2'd2,
               DONE = 2'd3;

    // Registers and wires
    reg [1:0] state, next_state;  // FSM state
    reg [2*WIDTH-1:0] accumulator;  // Accumulator for the result
    reg [WIDTH-1:0] multiplicand_reg;  // Register to hold multiplicand A
    reg [WIDTH-1:0] multiplier_reg;  // Register to hold multiplier B
    reg [$clog2(WIDTH/PARALLEL_OPS):0] counter;  // Counter to track cycles
    wire [WIDTH-1:0] partial_sum;  // Partial sum for each operation
    reg [WIDTH-1:0] shift_amount;  // Shift amount for parallel operations
    wire [2*WIDTH-1:0] sign_ext_multiplicand;  // Wire for sign extension logic for multiplicand
    wire [2*WIDTH-1:0] sign_ext_accumulator;   // Wire for sign extension logic for accumulator
    
    // FSM state transition logic
    always @(posedge clk or posedge rst) begin
        if (rst)
            state <= IDLE;
        else
            state <= next_state;
    end
    
    // FSM next state logic
    always @(*) begin
        case (state)
            IDLE: begin
                if (start && valid_in)
                    next_state = LOAD;
                else
                    next_state = IDLE;
            end
            LOAD: begin
                next_state = COMPUTE;
            end
            COMPUTE: begin
                if (counter == (WIDTH/PARALLEL_OPS) - 1)
                    next_state = DONE;
                else
                    next_state = COMPUTE;
            end
            DONE: begin
                next_state = IDLE;
            end
            default: next_state = IDLE;
        endcase
    end
    
    // FSM output logic and operations
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Reset all outputs and registers
            accumulator <= 0;
            multiplicand_reg <= 0;
            multiplier_reg <= 0;
            counter <= 0;
            result <= 0;
            valid_out <= 0;
            done <= 0;
            busy <= 0;
        end else begin
            case (state)
                IDLE: begin
                    valid_out <= 0;
                    done <= 0;
                    busy <= 0;
                end
                LOAD: begin
                    // Load multiplicand and multiplier
                    multiplicand_reg <= A;
                    multiplier_reg <= B;
                    accumulator <= 0;
                    counter <= 0;
                    busy <= 1;
                end
                COMPUTE: begin
                    // Perform parallel shift-and-add operations using for-loop
                    integer i;
                    for (i = 0; i < PARALLEL_OPS; i = i + 1) begin
                        if (multiplier_reg[counter * PARALLEL_OPS + i]) begin
                            accumulator <= accumulator + (sign_ext_multiplicand << (counter * PARALLEL_OPS + i));
                        end
                    end
                    
                    // Increment counter for next batch
                    counter <= counter + 1;
                end
                DONE: begin
                    // Set the result and output signals
                    result <= accumulator;
                    valid_out <= 1;
                    done <= 1;
                    busy <= 0;
                end
            endcase
        end
    end
    
    // Sign extension logic (for signed multiplication mode)
    assign sign_ext_multiplicand = signed_mode ? {{WIDTH{multiplicand_reg[WIDTH-1]}}, multiplicand_reg} : {WIDTH'b0, multiplicand_reg};
    assign sign_ext_accumulator = signed_mode ? {{WIDTH{accumulator[2*WIDTH-1]}}, accumulator} : accumulator;

endmodule