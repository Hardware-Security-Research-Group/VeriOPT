// Define the polynomial evaluation module
// Implementation Step 3: Implement the polynomial evaluation using Horner's method
module polynomial_evaluation(
    input signed [15:0] x,
    input signed [15:0] coeff0,
    input signed [15:0] coeff1,
    input signed [15:0] coeff2,
    input signed [15:0] coeff3,
    output signed [15:0] p_x,
    output signed [15:0] p_prime_x
);
    // Implement the polynomial evaluation using Horner's method
    assign p_x = coeff0 + x * (coeff1 + x * (coeff2 + x * coeff3));
    assign p_prime_x = coeff1 + x * (2 * coeff2 + x * 3 * coeff3);
endmodule

// Define the fixed-point division module
// Implementation Step 4: Implement the fixed-point division using a dedicated function
module fixed_point_division(
    input signed [15:0] dividend,
    input signed [15:0] divisor,
    output signed [15:0] quotient
);
    // Implement the fixed-point division using a dedicated function
    // Fix: Use signed division to handle negative numbers
    // Fix: Use /$ operator for division to avoid overflow
    assign quotient = $signed(dividend) /$ $signed(divisor);
endmodule

// Define the Newton-Raphson polynomial root finding module
// Implementation Step 1: Define the module and parameters
module newton_raphson_poly_fixedpoint(
    input clk,
    input rst,
    input start,
    input signed [15:0] x_init,
    input signed [15:0] coeff0,
    input signed [15:0] coeff1,
    input signed [15:0] coeff2,
    input signed [15:0] coeff3,
    output signed [15:0] root,
    output reg ready,
    output reg valid
);
    // Define the FSM states
    // Implementation Step 2: Implement the Finite State Machine (FSM)
    reg [1:0] state;
    parameter IDLE = 2'b00, CALC = 2'b01, VERIFY = 2'b10, DONE = 2'b11;

    // Define the polynomial coefficients and initial guess
    reg signed [15:0] x;
    reg signed [15:0] p_x;
    reg signed [15:0] p_prime_x;
    reg signed [15:0] quotient;
    reg [7:0] iteration_count;
    parameter EPSILON = 8; // Fix: Define EPSILON as a parameter

    // Implementation Step 2: Implement the FSM
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            state <= IDLE;
            ready <= 0;
            valid <= 0;
            x <= 0;
            iteration_count <= 0;
        end else begin
            case (state)
                IDLE: begin
                    // Wait for the start signal
                    if (start) begin
                        state <= CALC;
                        x <= x_init;
                        iteration_count <= 0;
                    end
                end
                CALC: begin
                    // Perform the Newton-Raphson iteration
                    polynomial_evaluation u_polynomial_evaluation(
                        .x(x),
                        .coeff0(coeff0),
                        .coeff1(coeff1),
                        .coeff2(coeff2),
                        .coeff3(coeff3),
                        .p_x(p_x),
                        .p_prime_x(p_prime_x)
                    );
                    // Fix: Check if p_prime_x is close to zero before division
                    if (p_prime_x > 1e-6) begin // Fix: Use a small delta value
                        fixed_point_division u_fixed_point_division(
                            .dividend(p_x),
                            .divisor(p_prime_x),
                            .quotient(quotient)
                        );
                        // Fix: Use /$ operator for division to avoid overflow
                        x <= x - quotient;
                        iteration_count <= iteration_count + 1;
                        if (iteration_count == 8'd10) begin
                            state <= VERIFY;
                        end
                    end else begin
                        state <= IDLE;
                        valid <= 0;
                    end
                end
                VERIFY: begin
                    // Verify the computed root
                    // Implementation Step 5: Implement the verification block
                    // Fix: Check if |p(root)| is within a specified tolerance
                    if (abs(p_x) < EPSILON) begin // Fix: Use abs function to get absolute value
                        state <= DONE;
                        valid <= 1;
                    end else begin
                        state <= IDLE;
                        valid <= 0;
                    end
                end
                DONE: begin
                    // Assert the ready flag
                    // Implementation Step 6: Implement the output logic
                    ready <= 1;
                    root <= x;
                end
            endcase
        end
    end

    // Fix: Define abs function to get absolute value
    function automatic signed [15:0] abs;
        input signed [15:0] a;
        begin
            if (a < 0) begin
                abs = -a;
            end else begin
                abs = a;
            end
        end
    endfunction

    // Fix: Define fx and calculate its absolute value
    reg signed [15:0] fx;
    always @(*) begin
        fx = coeff0 + x * (coeff1 + x * (coeff2 + x * coeff3));
    end
    reg signed [15:0] fx_abs;
    always @(*) begin
        fx_abs = abs(fx);
    end
endmodule