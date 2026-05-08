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

// Internal parameters for FSM states
parameter IDLE = 2'b00, LOAD = 2'b01, PROCESS = 2'b10, DONE = 2'b11;

// Internal registers and wires
reg [1:0] state;
reg [2*WIDTH-1:0] accumulator;
reg [WIDTH-1:0] cycle_count;
reg [PARALLEL_OPS-1:0] current_bits;
reg signed [2*WIDTH-1:0] extended_A, extended_B; // Fix: Correct width for sign extension
integer i;

// Initialization and Reset Logic
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Reset all registers to initial state
        state <= IDLE;
        accumulator <= 0;
        cycle_count <= 0;
        valid_out <= 0;
        done <= 0;
        busy <= 0;
    end else begin
        case (state)
            // FSM Controller: IDLE State
            IDLE: begin
                if (start && valid_in) begin
                    state <= LOAD;
                    busy <= 1;
                end
            end
            
            // FSM Controller: LOAD State
            LOAD: begin
                // Fix: Handle sign extension for signed mode, ensure proper width
                extended_A <= signed_mode && SIGNED ? $signed({{WIDTH{A[WIDTH-1]}}, A}) : {{WIDTH{1'b0}}, A};
                extended_B <= signed_mode && SIGNED ? $signed({{WIDTH{B[WIDTH-1]}}, B}) : {{WIDTH{1'b0}}, B};
                
                accumulator <= 0;
                cycle_count <= 0;
                state <= PROCESS;
            end
            
            // FSM Controller: PROCESS State
            PROCESS: begin
                if (cycle_count < WIDTH / PARALLEL_OPS) begin
                    // Load current bits of B for processing
                    current_bits <= extended_B[cycle_count*PARALLEL_OPS +: PARALLEL_OPS];
                    
                    // Parallel Shift-and-Add Logic
                    for (i = 0; i < PARALLEL_OPS; i = i + 1) begin
                        if (current_bits[i]) begin
                            // Fix: Correctly shift and add to accumulator
                            accumulator <= accumulator + (extended_A << (cycle_count*PARALLEL_OPS + i));
                        end
                    end
                    
                    // Increment cycle count
                    cycle_count <= cycle_count + 1;
                end else begin
                    state <= DONE;
                end
            end
            
            // FSM Controller: DONE State
            DONE: begin
                result <= accumulator;
                valid_out <= 1;
                done <= 1;
                busy <= 0;
                // Reset state to IDLE after completion
                state <= IDLE;
            end
        endcase
    end
end

endmodule