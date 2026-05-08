// Step 1: Define the module and its parameters
module newton_raphson_poly_fixedpoint(
    input clk,
    input rst,
    input start,
    input [15:0] x_init,
    input [15:0] coeff0,
    input [15:0] coeff1,
    input [15:0] coeff2,
    input [15:0] coeff3,
    output reg [15:0] root,
    output reg ready,
    output reg valid
);

// Step 2: Implement the finite state machine (FSM)
reg [1:0] state;
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        // Step 2.1: Initialize the state to IDLE
        state <= 2'b00;
    end else if (start) begin
        // Step 2.2: Transition to CALC state on start signal
        state <= 2'b01;
    end else if (state == 2'b01 && ready) begin
        // Step 2.3: Transition to VERIFY state after calculation
        state <= 2'b10;
    end else if (state == 2'b10 && valid) begin
        // Step 2.4: Transition to DONE state after verification
        state <= 2'b11;
    end
end

// Step 3: Implement the polynomial evaluation using Horner's method
reg [15:0] p_x;
always @(posedge clk) begin
    // Step 3.1: Evaluate the polynomial using Horner's method
    p_x <= coeff0 + (coeff1 * x_init) + (coeff2 * (x_init * x_init)) + (coeff3 * (x_init * x_init * x_init));
end

// Step 4: Implement the derivative calculation
reg [15:0] p_prime_x;
always @(posedge clk) begin
    // Step 4.1: Calculate the derivative
    p_prime_x <= coeff1 + (2 * coeff2 * x_init) + (3 * coeff3 * (x_init * x_init));
end

// Step 5: Implement the Newton-Raphson iteration
reg [15:0] x_next;
always @(posedge clk) begin
    // Step 5.1: Calculate the next estimate using the Newton-Raphson method
    x_next <= x_init - (p_x * fixed_point_division(p_prime_x, 16'd65536));
end

// Step 6: Implement the verification block
reg [15:0] tolerance;
parameter TOLERANCE = 16'd10;
always @(posedge clk) begin
    // Step 6.1: Set the tolerance for the verification block
    tolerance <= TOLERANCE;
end

always @(posedge clk) begin
    // Step 6.2: Check if the absolute value of p(x) is within the tolerance
    if (abs(p_x) < tolerance) begin
        valid <= 1'b1;
    end else begin
        valid <= 1'b0;
    end
end

// Step 7: Implement the fixed-point division function
function [15:0] fixed_point_division(input [15:0] dividend, input [15:0] divisor);
    // Step 7.1: Perform fixed-point division using extended-width arithmetic
    fixed_point_division = (dividend * 16'd65536) / divisor;
endfunction

// Step 8: Implement the clock and reset logic
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        // Step 8.1: Reset the state and signals on reset
        root <= 16'd0;
        ready <= 1'b0;
        valid <= 1'b0;
        x_init <= 16'd0;
    end else if (start) begin
        // Step 8.2: Latch the input x_init on start signal
        x_init <= x_init;
    end else if (state == 2'b01) begin
        // Step 8.3: Update the root and ready signals during calculation
        root <= x_next;
        ready <= 1'b1;
    end else if (state == 2'b10) begin
        // Step 8.4: Update the valid signal after verification
        valid <= valid;
    end
end

// Step 9: Implement the output logic
always @(posedge clk) begin
    // Step 9.1: Drive the output signals
    if (state == 2'b11) begin
        root <= root;
        ready <= 1'b1;
        valid <= valid;
    end
end

// Step 10: Implement the abs function for absolute value calculation
function [15:0] abs(input [15:0] x);
    if (x < 16'd0) begin
        // Step 10.1: Calculate the absolute value
        abs = -x;
    end else begin
        abs = x;
    end
end

// Handle overflow and underflow in fixed-point arithmetic
always @(posedge clk) begin
    // Check for overflow
    if (x_init > 16'd32767) begin
        x_init <= 16'd32767;
    end
    // Check for underflow
    if (x_init < 16'd-32768) begin
        x_init <= 16'd-32768;
    end
end

endmodule