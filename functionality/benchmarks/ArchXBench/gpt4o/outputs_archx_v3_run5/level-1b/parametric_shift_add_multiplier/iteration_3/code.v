// Verilog code for Configurable Parallel Shift-and-Add Integer Multiplier
// Fixed version with corrections based on evaluator suggestions

module shift_add_mult #(
    parameter WIDTH = 16,         // Operand width (8, 16, 32, etc.)
    parameter PARALLEL_OPS = 1,   // Number of shift-add operations per cycle
    parameter SIGNED = 1          // Enable signed operation by default
) (
    input clk,                    // Clock signal
    input rst,                    // Synchronous reset
    input start,                  // Start multiplication
    input valid_in,               // Input valid
    input [WIDTH-1:0] A,          // Operand A (multiplicand)
    input [WIDTH-1:0] B,          // Operand B (multiplier)
    input signed_mode,            // 0: unsigned, 1: signed multiplication
    output reg [2*WIDTH-1:0] result, // Output product
    output reg valid_out,         // Output valid
    output reg done,              // Multiplication complete
    output reg busy               // FSM busy indicator
);

    // FSM state declarations
    localparam IDLE      = 2'b00;
    localparam LOAD      = 2'b01;
    localparam CALCULATE = 2'b10;
    localparam DONE      = 2'b11;

    // Registers and wires
    reg [1:0] state, next_state;     // FSM state registers
    reg [2*WIDTH-1:0] accumulator;   // Accumulator for intermediate results
    reg [WIDTH-1:0] multiplicand;    // Shifted multiplicand
    reg [WIDTH-1:0] multiplier;      // Multiplier input
    reg [$clog2(WIDTH/PARALLEL_OPS):0] counter; // Counter to track cycles
    reg [WIDTH-1:0] step;            // Current step of PARALLEL_OPS processed

    // Sign-extended versions of inputs
    wire [2*WIDTH-1:0] multiplicand_ext = signed_mode && multiplicand[WIDTH-1] ? {{WIDTH{1'b1}}, multiplicand} : {{WIDTH{1'b0}}, multiplicand};
    wire [WIDTH-1:0] multiplier_ext = signed_mode && multiplier[WIDTH-1] ? {{WIDTH{1'b1}}, multiplier} : {{WIDTH{1'b0}}, multiplier};

    // FSM state transitions
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            state <= IDLE;
        end else begin
            state <= next_state;
        end
    end

    // FSM next state logic
    always @(*) begin
        case (state)
            IDLE: begin
                if (start && valid_in) begin
                    next_state = LOAD;
                end else begin
                    next_state = IDLE;
                end
            end
            LOAD: begin
                next_state = CALCULATE;
            end
            CALCULATE: begin
                if (counter >= (WIDTH/PARALLEL_OPS)) begin
                    next_state = DONE;
                end else begin
                    next_state = CALCULATE;
                end
            end
            DONE: begin
                next_state = IDLE;
            end
            default: next_state = IDLE;
        endcase
    end

    // FSM output and operations
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            accumulator <= 0;
            multiplicand <= 0;
            multiplier <= 0;
            counter <= 0;
            step <= 0;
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
                    // Initialize multiplication
                    accumulator <= 0;
                    multiplicand <= A;
                    multiplier <= B;
                    counter <= 0;
                    step <= 0;
                    busy <= 1;
                    done <= 0;
                end
                CALCULATE: begin
                    // Perform PARALLEL_OPS shift-and-add operations
                    if (multiplier_ext[step +: PARALLEL_OPS] != 0) begin
                        accumulator <= accumulator + (multiplicand_ext << step);
                    end
                    step <= step + PARALLEL_OPS;
                    counter <= counter + 1;
                end
                DONE: begin
                    result <= accumulator;
                    valid_out <= 1;
                    done <= 1;
                    busy <= 0;
                end
            endcase
        end
    end

endmodule