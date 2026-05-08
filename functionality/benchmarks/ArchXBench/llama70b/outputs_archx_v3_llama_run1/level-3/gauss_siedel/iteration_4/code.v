// Define the module with parameters for DATA_WIDTH and FRAC
module gauss_seidel_2x2_solver #(
    parameter DATA_WIDTH = 16, // Define the parameter DATA_WIDTH
    parameter FRAC = 8 // Define the parameter FRAC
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

// Step 1: Define parameters and internal signals
// Define the internal signals for the coefficients, constants, and solution estimates
reg [DATA_WIDTH-1:0] inv_a11, inv_a22;
reg [DATA_WIDTH-1:0] x1_next, x2_next;
reg [DATA_WIDTH-1:0] temp_x1, temp_x2;

// Step 2: Implement the finite state machine (FSM)
// Define the FSM states: IDLE, CALC, and DONE
parameter IDLE = 2'd0;
parameter CALC = 2'd1;
parameter DONE = 2'd2;

// Define the internal signal for the current state
reg [1:0] state;
reg [3:0] iteration;

// Step 3: Calculate the multiplicative inverses
// Define the reciprocal function
function [DATA_WIDTH-1:0] reciprocal(input [DATA_WIDTH-1:0] a);
    // Calculate the reciprocal using the formula: reciprocal(a) = (1 << (2*FRAC)) / a
    if (a == 0) begin // Check for division by zero
        reciprocal = 0; // Return 0 if a is 0
    end else begin
        reciprocal = (1 << (2*FRAC)) / a;
    end
endfunction

// Step 4: Implement the Gauss-Seidel iteration
// Define the internal signals for the temporary values
reg [DATA_WIDTH-1:0] temp_x1_next, temp_x2_next;

// Step 5: Implement the arithmetic operations
// Define the multiplication and addition functions
function [2*DATA_WIDTH-1:0] mult(input [DATA_WIDTH-1:0] a, input [DATA_WIDTH-1:0] b);
    mult = a * b;
endfunction

function [2*DATA_WIDTH-1:0] add(input [2*DATA_WIDTH-1:0] a, input [2*DATA_WIDTH-1:0] b);
    add = a + b;
endfunction

// Step 6: Implement the output logic
// Define the internal signal for the ready flag
reg ready_int;

// Step 7: Implement the reset logic
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        // Reset the internal registers
        state <= IDLE; // Reset state to IDLE // Fix: Reset state to IDLE
        x1 <= 0;
        x2 <= 0;
        ready_int <= 0; // Reset ready_int to 0 // Fix: Reset ready_int to 0
        inv_a11 <= 0;
        inv_a22 <= 0;
        x1_next <= 0;
        x2_next <= 0;
        temp_x1 <= 0;
        temp_x2 <= 0;
        iteration <= 0; // Reset iteration to 0 // Fix: Reset iteration to 0
    end else begin
        case (state)
            IDLE: begin
                // Wait for the start signal
                if (start && (state == IDLE)) begin // Fix: Check for start signal only when state is IDLE
                    // Initialize the internal registers
                    state <= CALC;
                    x1 <= x1_init;
                    x2 <= x2_init;
                    inv_a11 <= reciprocal(a11);
                    inv_a22 <= reciprocal(a22);
                    iteration <= 0;
                end
            end
            CALC: begin
                // Perform the Gauss-Seidel iteration
                temp_x1_next = (b1 - mult(a12, x2)) * inv_a11;
                temp_x2_next = (b2 - mult(a21, temp_x1_next)) * inv_a22;
                x1 <= temp_x1_next;
                x2 <= temp_x2_next;
                iteration <= iteration + 1;
                if (iteration == 4'd15) begin
                    // Finish the iteration
                    state <= DONE;
                    ready_int <= 1; // Assert ready signal // Fix: Assert ready signal
                end
            end
            DONE: begin
                // Output the final solution
                // ready_int is already asserted in the CALC state
            end
        endcase
    end
end

// Assign the ready flag to the output
assign ready = ready_int;

endmodule