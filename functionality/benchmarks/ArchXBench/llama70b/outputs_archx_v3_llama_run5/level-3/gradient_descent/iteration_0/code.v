// Step 1: Define Parameters and Constants
parameter n = 16; // bit-width
parameter m = 8;  // fractional bits
parameter MAX_ITER = 100; // maximum number of iterations

// Step 2: Implement Fixed-Point Arithmetic Operations
function signed [n-1:0] fix_mult(signed [n-1:0] a, signed [n-1:0] b);
    // Fixed-point multiplication
    reg [2*n-1:0] temp;
    temp = a * b;
    fix_mult = temp >>> m;
endfunction

function signed [n-1:0] fix_add(signed [n-1:0] a, signed [n-1:0] b);
    // Fixed-point addition
    fix_add = a + b;
endfunction

function signed [n-1:0] fix_sub(signed [n-1:0] a, signed [n-1:0] b);
    // Fixed-point subtraction
    fix_sub = a - b;
endfunction

// Step 3: Design the Finite State Machine (FSM)
module gradient_descent_poly(
    input clk,
    input rst,
    input start,
    input signed [n-1:0] x,
    input signed [n-1:0] alpha,
    input signed [n-1:0] a,
    input signed [n-1:0] b,
    output reg signed [n-1:0] x_next,
    output reg ready
);

reg [n-1:0] x_reg; // Register to hold the current x value
reg [n-1:0] f_prime; // Register to hold the derivative f'(x)
reg [n-1:0] x_next_reg; // Register to hold the updated x value
reg [7:0] iter_count; // Register to count the number of iterations
reg [1:0] state; // Register to hold the current state (IDLE, CALC, DONE)

// Step 4: Implement the Iterative Update
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        // Reset conditions
        state <= 0; // IDLE state
        x_reg <= 0;
        f_prime <= 0;
        x_next_reg <= 0;
        iter_count <= 0;
        ready <= 0;
    end else if (start) begin
        // Start signal asserted
        state <= 1; // CALC state
        x_reg <= x;
        iter_count <= 0;
    end else if (state == 1) begin
        // CALC state
        f_prime <= fix_mult(2, fix_mult(a, x_reg)) >>> m + b;
        x_next_reg <= fix_sub(x_reg, fix_mult(alpha, f_prime));
        if (iter_count == MAX_ITER - 1) begin
            // Maximum iterations reached
            state <= 2; // DONE state
            x_next <= x_next_reg;
            ready <= 1;
        end else begin
            // Update x and increment iteration count
            x_reg <= x_next_reg;
            iter_count <= iter_count + 1;
        end
    end else if (state == 2) begin
        // DONE state
        // No action
    end
end

endmodule