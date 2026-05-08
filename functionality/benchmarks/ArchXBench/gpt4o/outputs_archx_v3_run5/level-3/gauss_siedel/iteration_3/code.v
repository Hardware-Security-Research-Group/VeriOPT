module gauss_seidel_2x2_solver #(
    parameter DATA_WIDTH = 32, // Updated to match testbench
    parameter FRAC = 16        // Updated to match testbench
)(
    input clk,
    input rst,
    input start,
    input [DATA_WIDTH-1:0] a11,
    input [DATA_WIDTH-1:0] a12,
    input [DATA_WIDTH-1:0] a21,
    input [DATA_WIDTH-1:0] a22,
    input [DATA_WIDTH-1:0] b1,
    input [DATA_WIDTH-1:0] b2,
    input [DATA_WIDTH-1:0] x1_init,
    input [DATA_WIDTH-1:0] x2_init,
    output reg [DATA_WIDTH-1:0] x1,
    output reg [DATA_WIDTH-1:0] x2,
    output reg ready
);

    // FSM states
    typedef enum reg [1:0] {
        IDLE = 2'b00,   // IDLE state
        CALC = 2'b01,   // CALC state
        DONE = 2'b10    // DONE state
    } state_t;
    
    state_t state; // State register
    reg [DATA_WIDTH-1:0] inv_a11, inv_a22; // Registers for inverse values
    reg [DATA_WIDTH-1:0] x1_temp, x2_temp; // Temporary registers for iterations
    reg [7:0] iter_count; // Iteration count register
    reg [DATA_WIDTH-1:0] x1_next, x2_next; // Registers for next iteration values

    // FSM and logic for computing inverses and iterations
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Fix: Reset all necessary registers
            inv_a11 <= 0;
            inv_a22 <= 0;
            state <= IDLE;
            ready <= 0;
            iter_count <= 0;
            x1 <= 0;
            x2 <= 0;
            x1_temp <= 0;
            x2_temp <= 0;
        end else begin
            case (state)
                IDLE: begin
                    if (start) begin
                        // Fix: Compute inverses when start is asserted
                        inv_a11 <= (1 << (2*FRAC)) / a11; // Compute inv_a11
                        inv_a22 <= (1 << (2*FRAC)) / a22; // Compute inv_a22
                        x1_temp <= x1_init;
                        x2_temp <= x2_init;
                        iter_count <= 0;
                        state <= CALC; // Transition to CALC state
                    end
                end
                
                CALC: begin
                    if (iter_count < 100) begin // Fixed number of iterations
                        // Fix: Ensure correct calculation and update of x1_next and x2_next
                        x1_next = ((b1 - ((a12 * x2_temp) >> FRAC)) * inv_a11) >> FRAC;
                        x2_next = ((b2 - ((a21 * x1_next) >> FRAC)) * inv_a22) >> FRAC;
                        x1_temp <= x1_next; // Store the updated value for x1
                        x2_temp <= x2_next; // Store the updated value for x2
                        iter_count <= iter_count + 1;
                    end else begin
                        state <= DONE; // Transition to DONE state
                    end
                end
                
                DONE: begin
                    // Fix: Output the computed x1 and x2 values
                    x1 <= x1_temp; 
                    x2 <= x2_temp; 
                    ready <= 1;    // Set the ready signal
                end
            endcase
        end
    end
endmodule