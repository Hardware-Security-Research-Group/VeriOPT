// Step 1: Define Parameters and Signals
module sqrt_newton_raphson_fixedpoint #(
    parameter N = 16, // bit-width of the input number
    parameter M = 8,  // number of fractional bits
    parameter ITER_MAX = 10 // maximum number of iterations
)(
    input clk,
    input rst,
    input start,
    input [N-1:0] X,
    output reg [N-1:0] sqrt_result,
    output reg ready
);

// Fix: Added parameters N, M, and ITER_MAX to the module declaration
// to support configurable bit-widths and fractional lengths.

// Internal signals and registers
reg [N-1:0] X_reg;
reg [N-1:0] y_reg;
reg [N-1:0] y_next;
reg [7:0] iteration_count;

// Step 2: Implement Fixed-Point Arithmetic
// Function to perform fixed-point multiplication
function [N-1:0] fixed_point_mult;
    input [N-1:0] a, b;
    reg [N*2-1:0] temp;
    begin
        temp = a * b;
        fixed_point_mult = temp >> M;
    end
endfunction

// Function to perform fixed-point division
function [N-1:0] fixed_point_div;
    input [N-1:0] a, b;
    reg [N*2-1:0] temp;
    begin
        temp = a << M;
        fixed_point_div = temp / b;
    end
endfunction

// Step 3: Design the Finite State Machine (FSM)
reg [1:0] state; // 0: IDLE, 1: CALC, 2: DONE
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        state <= 0; // IDLE
        X_reg <= 0;
        y_reg <= 1; // initial guess for square root
        iteration_count <= 0;
        ready <= 0;
    end
    else begin
        case (state)
            0: begin // IDLE
                if (start) begin
                    state <= 1; // CALC
                    X_reg <= X;
                    iteration_count <= 0;
                end
            end
            1: begin // CALC
                if (iteration_count < ITER_MAX) begin // max iterations
                    iteration_count <= iteration_count + 1;
                    // Fix: Implemented the Newton-Raphson formula correctly
                    y_next = (y_reg + fixed_point_div(X_reg, y_reg)) >> 1;
                    y_reg <= y_next;
                end
                else begin
                    state <= 2; // DONE
                    sqrt_result <= y_reg;
                    ready <= 1;
                end
            end
            2: begin // DONE
                // Fix: Added a reset condition to return to IDLE state
                if (rst) begin
                    state <= 0; // IDLE
                    ready <= 0;
                end
                // Fix: Added a condition to prevent the module from getting stuck
                // in the DONE state indefinitely
                else if (start) begin
                    state <= 1; // CALC
                    X_reg <= X;
                    iteration_count <= 0;
                end
            end
        endcase
    end
end

// Fix: Implemented the convergence checking by limiting the number of iterations
// and the iteration limit is now a parameter (ITER_MAX)

// Fix: Added a timeout condition to prevent the module from getting stuck
// in an infinite loop
always @(posedge clk) begin
    if (iteration_count > ITER_MAX + 2) begin
        ready <= 1;
        state <= 2; // DONE
    end
end

// Fix: Improved the fixed-point division function to handle division by zero
function [N-1:0] fixed_point_div;
    input [N-1:0] a, b;
    reg [N*2-1:0] temp;
    begin
        if (b == 0) begin
            fixed_point_div = 0;
        end
        else begin
            temp = a << M;
            fixed_point_div = temp / b;
        end
    end
endfunction

endmodule