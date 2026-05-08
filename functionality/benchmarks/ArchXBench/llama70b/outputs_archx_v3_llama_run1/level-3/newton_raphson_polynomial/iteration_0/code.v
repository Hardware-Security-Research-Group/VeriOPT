// Define the polynomial evaluation module
// Implementation Step 3: Implement the polynomial evaluation using Horner's method
module polynomial_evaluation(
    input [15:0] x,
    input [15:0] coeff0,
    input [15:0] coeff1,
    input [15:0] coeff2,
    input [15:0] coeff3,
    output [15:0] p_x,
    output [15:0] p_prime_x
);
    // Implement the polynomial evaluation using Horner's method
    assign p_x = coeff0 + x * (coeff1 + x * (coeff2 + x * coeff3));
    assign p_prime_x = coeff1 + x * (2 * coeff2 + x * 3 * coeff3);
endmodule

// Define the fixed-point division module
// Implementation Step 4: Implement the fixed-point division using a dedicated function
module fixed_point_division(
    input [15:0] dividend,
    input [15:0] divisor,
    output [15:0] quotient
);
    // Implement the fixed-point division using a dedicated function
    assign quotient = (dividend << 8) / divisor;
endmodule

// Define the Newton-Raphson polynomial root finding module
// Implementation Step 1: Define the module and parameters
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
    // Define the FSM states
    // Implementation Step 2: Implement the Finite State Machine (FSM)
    reg [1:0] state;
    parameter IDLE = 2'b00, CALC = 2'b01, VERIFY = 2'b10, DONE = 2'b11;

    // Define the polynomial coefficients and initial guess
    reg [15:0] x;
    reg [15:0] p_x;
    reg [15:0] p_prime_x;
    reg [15:0] quotient;
    reg [7:0] iteration_count;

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
                    fixed_point_division u_fixed_point_division(
                        .dividend(p_x),
                        .divisor(p_prime_x),
                        .quotient(quotient)
                    );
                    x <= x - quotient;
                    iteration_count <= iteration_count + 1;
                    if (iteration_count == 8'd10) begin
                        state <= VERIFY;
                    end
                end
                VERIFY: begin
                    // Verify the computed root
                    // Implementation Step 5: Implement the verification block
                    if (p_x < 16'd1000) begin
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

    // Implementation Step 7: Implement the clock and reset logic
    // Done in the FSM
endmodule