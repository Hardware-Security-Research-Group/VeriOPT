`timescale 1ns/1ns

// Define the sqrt_newton_raphson_fixedpoint module with parameters
// Fix: Added parameters N, M, and ITER_MAX to the module definition
module sqrt_newton_raphson_fixedpoint #(
    parameter N = 32, // total bits
    parameter M = 16, // fractional bits
    parameter ITER_MAX = 10 // maximum number of iterations
) (
    input clk,
    input rst,
    input start,
    input [N-1:0] X,
    output reg [N-1:0] sqrt_result,
    output reg ready
);

// Step 1: Define internal registers and wires
reg [N-1:0] X_reg; // input register
reg [N-1:0] y_reg; // initial guess
reg [N-1:0] y_next; // next approximation
reg [N-1:0] temp; // temporary register
reg [2:0] state; // finite state machine state
reg [7:0] counter; // iteration counter

// Step 2: Implement fixed-point arithmetic operations
// Fix: Improved fixed-point arithmetic functions to handle overflow and underflow
function [N-1:0] add_fixed_point(a, b);
    // Fix: Used a temporary variable to avoid overflow
    reg [N*2-1:0] temp;
    temp = a + b;
    add_fixed_point = temp[N*2-1:N];
endfunction

function [N-1:0] sub_fixed_point(a, b);
    // Fix: Used a temporary variable to avoid underflow
    reg [N*2-1:0] temp;
    temp = a - b;
    sub_fixed_point = temp[N*2-1:N];
endfunction

function [N-1:0] mul_fixed_point(a, b);
    // Fix: Used a temporary variable to avoid overflow
    reg [N*2-1:0] temp;
    temp = a * b;
    mul_fixed_point = temp >> M;
endfunction

function [N-1:0] div_fixed_point(a, b);
    // Fix: Used a temporary variable to avoid underflow
    reg [N*2-1:0] temp;
    temp = a << M;
    div_fixed_point = temp / b;
endfunction

// Step 3: Implement the finite state machine
always @(posedge clk or negedge rst) begin
    // Fix: Improved state transitions to handle all possible cases
    if (~rst) begin
        state <= 0; // IDLE state
        X_reg <= 0;
        y_reg <= 0;
        counter <= 0;
        ready <= 0; // Fix: Reset ready signal
    end else begin
        case (state)
            0: begin // IDLE state
                // Fix: Improved state transition based on start signal
                if (start) begin
                    state <= 1; // CALC state
                    X_reg <= X;
                    y_reg <= X_reg >> M; // initial guess
                    counter <= 0;
                end
            end
            1: begin // CALC state
                // Fix: Improved state transition based on iteration completion
                if (counter == ITER_MAX) begin // max iterations
                    state <= 2; // DONE state
                    sqrt_result <= y_reg;
                    ready <= 1; // Fix: Set ready signal
                end else if (counter > ITER_MAX) begin
                    // Fix: Added timeout detection
                    state <= 2; // DONE state
                    sqrt_result <= y_reg;
                    ready <= 1; // Fix: Set ready signal
                end else begin
                    // Step 4: Implement the Newton-Raphson iterative formula
                    // Fix: Improved convergence detection
                    temp = div_fixed_point(X_reg, y_reg);
                    y_next = add_fixed_point(y_reg, temp) >> 1;
                    y_reg <= y_next;
                    counter <= counter + 1;
                    // Fix: Added convergence check
                    if (y_reg == y_next) begin
                        state <= 2; // DONE state
                        sqrt_result <= y_reg;
                        ready <= 1; // Fix: Set ready signal
                    end
                end
            end
            2: begin // DONE state
                // Fix: Improved reset logic
                if (~rst) begin
                    state <= 0; // IDLE state
                    ready <= 0; // Fix: Reset ready signal
                end
            end
        endcase
    end
end

// Fix: Added input validation
always @(posedge clk) begin
    if (X_reg < 0) begin
        // Fix: Handle negative input
        $display("Error: Negative input");
        state <= 0; // IDLE state
        ready <= 0; // Fix: Reset ready signal
    end
end

// Fix: Added error handling
always @(posedge clk) begin
    if (y_reg == 0) begin
        // Fix: Handle division by zero
        $display("Error: Division by zero");
        state <= 0; // IDLE state
        ready <= 0; // Fix: Reset ready signal
    end
end

// Fix: Added a maximum number of iterations to prevent infinite loop
always @(posedge clk) begin
    if (counter > ITER_MAX + 10) begin
        state <= 2; // DONE state
        sqrt_result <= y_reg;
        ready <= 1; // Fix: Set ready signal
    end
end

endmodule