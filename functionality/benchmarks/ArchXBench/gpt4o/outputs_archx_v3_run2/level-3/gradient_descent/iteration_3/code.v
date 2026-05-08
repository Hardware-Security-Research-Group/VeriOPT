`timescale 1ns/1ns

// Gradient Descent Module
module gradient_descent_poly #(
    parameter n = 16,          // Bit-width of the inputs and outputs
    parameter m = 8,           // Number of fractional bits
    parameter MAX_ITER = 100   // Maximum number of iterations
)(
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

    // FSM state definitions
    localparam IDLE = 2'b00, CALC = 2'b01, DONE = 2'b10;
    reg [1:0] state; // Step 1: Define the FSM States

    // Registers and Wires
    reg signed [n-1:0] x_reg;           // Stores current estimate of x
    reg [7:0] iter_count;               // Iteration counter
    wire signed [2*n-1:0] f_prime_ext;  // Extended width for f'(x) calculation
    wire signed [n-1:0] f_prime;        // f'(x) in n-bit width
    wire signed [2*n-1:0] update_value_ext; // Extended width for update calculation
    wire signed [n-1:0] update_value;   // Update value in n-bit width
    wire signed [n-1:0] next_x;         // Next x value

    // Step 2: Initialize Registers and FSM
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            state <= IDLE;
            x_reg <= 0;
            iter_count <= 0;
            ready <= 0;
        end else begin
            case (state)
                IDLE: begin
                    if (start) begin
                        x_reg <= x; // Latch initial input x
                        iter_count <= 0;
                        state <= CALC;
                    end
                end
                
                CALC: begin
                    if (iter_count < MAX_ITER) begin
                        x_reg <= next_x; // Update x_reg with next_x
                        iter_count <= iter_count + 1;
                    end else begin
                        state <= DONE; // Transition to DONE state
                    end
                end

                DONE: begin
                    ready <= 1; // Assert ready signal
                end
            endcase
        end
    end

    // Step 3: Compute the Derivative f'(x)
    assign f_prime_ext = (2 * a * x_reg); // Extended bit-width multiplication
    assign f_prime = (f_prime_ext >>> m) + b; // Scale back and add b

    // Step 4: Calculate the Update Value
    assign update_value_ext = alpha * f_prime; // Extended bit-width multiplication
    assign update_value = update_value_ext >>> m; // Scale back to n-bit

    // Step 5: Update x
    assign next_x = x_reg - update_value; // Calculate next_x

    // Step 6: Manage Iterations and Convergence
    // Already managed inside the always block for FSM

    // Step 7: Output Results
    // x_next is updated and ready is asserted in the DONE state
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            x_next <= 0;
        end else if (state == DONE) begin
            x_next <= x_reg; // Latch final x_reg to x_next
        end
    end

endmodule