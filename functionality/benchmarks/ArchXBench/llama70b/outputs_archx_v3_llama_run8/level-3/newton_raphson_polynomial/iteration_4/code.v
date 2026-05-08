// Step 1: Define the Module and Parameters
module newton_raphson_poly_fixedpoint #(
    parameter WIDTH = 16, // parameter WIDTH
    parameter FRAC = 8,  // parameter FRAC
    parameter MAX_ITER = 50 // parameter MAX_ITER
)(
    input clk,
    input rst,
    input start,
    input [WIDTH-1:0] x_init,
    input [WIDTH-1:0] coeff0,
    input [WIDTH-1:0] coeff1,
    input [WIDTH-1:0] coeff2,
    input [WIDTH-1:0] coeff3,
    output reg [WIDTH-1:0] root,
    output reg ready,
    output reg valid
);

// Step 2: Implement the Finite State Machine (FSM)
reg [1:0] state; // IDLE, CALC, VERIFY, DONE
reg [5:0] iter; // iteration counter
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        // Step 2a: Initialize the state to IDLE
        state <= 2'd0; // IDLE
        iter <= 6'd0; // reset iteration counter
        ready <= 1'd0; // Initialize ready signal to 0
    end else if (start) begin
        // Step 2b: Transition to CALC state when start signal is asserted
        state <= 2'd1; // CALC
        iter <= 6'd0; // reset iteration counter
        ready <= 1'd0; // Reset ready signal to 0
    end else if (state == 2'd1 && iter == MAX_ITER) begin
        // Step 2c: Transition to VERIFY state when maximum iterations are reached
        state <= 2'd2; // VERIFY
        ready <= 1'd1; // Set ready signal to 1
    end else if (state == 2'd1) begin
        // Step 2d: Increment iteration counter
        iter <= iter + 1;
        if (iter == MAX_ITER) begin
            // Step 2e: Set ready signal to 1 when maximum iterations are reached
            ready <= 1'd1;
        end else if (x_init < 0 || x_init > (1 << (WIDTH - FRAC))) begin
            // Step 2f: Set ready signal to 1 if x_init is out of range
            ready <= 1'd1;
        end
    end else if (state == 2'd2) begin
        // Step 2g: Transition to DONE state when verification is complete
        state <= 2'd3; // DONE
        ready <= 1'd1; // Set ready signal to 1
    end
end

// Step 3: Implement the Polynomial Evaluation using Horner's Method
reg [WIDTH*2-1:0] p_x, p_x_prime;
reg [WIDTH-1:0] x_scaled; // scaled x value
reg [WIDTH-1:0] coeff0_scaled, coeff1_scaled, coeff2_scaled, coeff3_scaled; // scaled coefficients
always @(*) begin
    // Step 3a: Check if x_init is within valid range
    if (x_init < 0 || x_init > (1 << (WIDTH - FRAC))) begin
        // Step 3b: Handle out-of-range x_init value
        x_scaled = 0;
    end else begin
        // Step 3c: Scale the x value according to the FRAC parameter
        x_scaled = x_init >> FRAC;
    end
    
    // Step 3d: Check if coefficients are within valid range
    if (coeff0 < 0 || coeff0 > (1 << (WIDTH - FRAC))) begin
        // Step 3e: Handle out-of-range coefficient value
        coeff0_scaled = 0;
    end else begin
        // Step 3f: Scale the coefficient value according to the FRAC parameter
        coeff0_scaled = coeff0 >> FRAC;
    end
    
    if (coeff1 < 0 || coeff1 > (1 << (WIDTH - FRAC))) begin
        // Step 3g: Handle out-of-range coefficient value
        coeff1_scaled = 0;
    end else begin
        // Step 3h: Scale the coefficient value according to the FRAC parameter
        coeff1_scaled = coeff1 >> FRAC;
    end
    
    if (coeff2 < 0 || coeff2 > (1 << (WIDTH - FRAC))) begin
        // Step 3i: Handle out-of-range coefficient value
        coeff2_scaled = 0;
    end else begin
        // Step 3j: Scale the coefficient value according to the FRAC parameter
        coeff2_scaled = coeff2 >> FRAC;
    end
    
    if (coeff3 < 0 || coeff3 > (1 << (WIDTH - FRAC))) begin
        // Step 3k: Handle out-of-range coefficient value
        coeff3_scaled = 0;
    end else begin
        // Step 3l: Scale the coefficient value according to the FRAC parameter
        coeff3_scaled = coeff3 >> FRAC;
    end
    
    // Step 3m: Evaluate the polynomial p(x) using Horner's method
    p_x = coeff0_scaled + (coeff1_scaled * x_scaled) + (coeff2_scaled * (x_scaled * x_scaled)) + (coeff3_scaled * (x_scaled * x_scaled * x_scaled));
    // Step 3n: Evaluate the derivative p'(x) using Horner's method
    p_x_prime = coeff1_scaled + (2 * coeff2_scaled * x_scaled) + (3 * coeff3_scaled * (x_scaled * x_scaled));
end

// Step 4: Implement the Newton-Raphson Iterative Method
reg [WIDTH*2-1:0] x_next;
always @(*) begin
    // Step 4a: Compute the reciprocal of p'(x)
    reg [WIDTH*2-1:0] inv_p_x_prime;
    if (p_x_prime == 0) begin
        // Step 4b: Handle the case where p'(x) is zero
        inv_p_x_prime = {WIDTH*2{1'b0}};
    end else begin
        inv_p_x_prime = {WIDTH*2{1'b1}} / p_x_prime;
    end
    // Step 4c: Compute x_next using the Newton-Raphson recurrence relation
    x_next = x_scaled - (p_x * inv_p_x_prime);
end

// Step 5: Implement the Verification Block
reg [WIDTH-1:0] tolerance;
reg [WIDTH-1:0] abs_p_x; // Define a new register to hold the absolute value of p_x
function [WIDTH-1:0] abs; // Define the abs function
    input [WIDTH-1:0] a;
    begin
        if (a < 0)
            abs = -a;
        else
            abs = a;
    end
endfunction
always @(*) begin
    // Step 5a: Define the tolerance value
    tolerance = 8; // example tolerance value
    abs_p_x = abs(p_x[WIDTH-1:0]); // Compute the absolute value of p_x
    if (state == 2'd2) begin
        // Step 5b: Check if the absolute value of p(x) is less than the tolerance
        if (abs_p_x < tolerance) begin
            // Step 5c: Set the valid signal to 1 if the root is valid
            valid <= 1'd1;
        end else begin
            // Step 5d: Set the valid signal to 0 if the root is not valid
            valid <= 1'd0;
        end
    end
end

// Step 6: Implement the Fixed-Point Arithmetic Operations
function [WIDTH*2-1:0] add_fixed_point;
    input [WIDTH-1:0] a, b;
    begin
        // Step 6a: Implement the addition of two fixed-point numbers
        add_fixed_point = a + b;
    end
endfunction

function [WIDTH*2-1:0] sub_fixed_point;
    input [WIDTH-1:0] a, b;
    begin
        // Step 6b: Implement the subtraction of two fixed-point numbers
        sub_fixed_point = a - b;
    end
endfunction

function [WIDTH*2-1:0] mul_fixed_point;
    input [WIDTH-1:0] a, b;
    begin
        // Step 6c: Implement the multiplication of two fixed-point numbers
        mul_fixed_point = a * b;
    end
endfunction

function [WIDTH*2-1:0] div_fixed_point;
    input [WIDTH-1:0] a, b;
    begin
        // Step 6d: Implement the division of two fixed-point numbers
        if (b == 0) begin
            // Step 6e: Handle the case where the divisor is zero
            div_fixed_point = {WIDTH*2{1'b0}};
        end else begin
            div_fixed_point = a / b;
        end
    end
endfunction

// Step 7: Implement the Clock and Reset Logic
reg [WIDTH-1:0] x_reg; // Define a new register to hold the current x value
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        // Step 7a: Reset the root and ready signals
        root <= {WIDTH{1'b0}};
        ready <= 1'd0;
        x_reg <= {WIDTH{1'b0}};
    end else if (state == 2'd1) begin
        // Step 7b: Update the x value using the computed x_next value
        x_reg <= x_next[WIDTH-1:0];
        if (iter == MAX_ITER) begin
            // Step 7c: Set the ready signal to 1 when maximum iterations are reached
            ready <= 1'd1;
        end else if (x_init < 0 || x_init > (1 << (WIDTH - FRAC))) begin
            // Step 7d: Set ready signal to 1 if x_init is out of range
            ready <= 1'd1;
        end
    end else if (state == 2'd3) begin
        // Step 7e: Output the computed root value
        root <= x_reg;
    end
end

// Step 8: Implement the Output Logic
always @(*) begin
    if (state == 2'd3) begin
        // Step 8a: Output the computed root value and the verification result
        root <= x_reg;
        valid <= (abs_p_x < tolerance) ? 1'd1 : 1'd0;
    end
end

endmodule