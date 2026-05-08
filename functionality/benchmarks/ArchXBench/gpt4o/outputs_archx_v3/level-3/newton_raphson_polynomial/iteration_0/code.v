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
reg [1:0] next_state;
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        state <= 2'd0; // IDLE state
    end else begin
        state <= next_state;
    end
end

always @(*) begin
    case (state)
        2'd0: begin // IDLE state
            // Step 2a: Latch the input x_init and initialize the computation
            if (start) begin
                next_state <= 2'd1; // CALC state
            end else begin
                next_state <= 2'd0; // stay in IDLE state
            end
        end
        2'd1: begin // CALC state
            // Step 3: Implement the polynomial evaluation using Horner's method
            reg [15:0] p_x;
            reg [15:0] x;
            x = x_init;
            // Step 3a: Evaluate the polynomial using Horner's method
            p_x = coeff0 + (coeff1 * x) + (coeff2 * (x * x)) + (coeff3 * (x * x * x));
            // Step 4: Implement the derivative calculation
            reg [15:0] p_prime_x;
            // Step 4a: Calculate the derivative of the polynomial
            p_prime_x = coeff1 + (2 * coeff2 * x) + (3 * coeff3 * (x * x));
            // Step 5: Implement the Newton-Raphson iteration
            reg [15:0] x_next;
            // Step 5a: Calculate the next estimate of the root
            x_next = x - (p_x / p_prime_x);
            // Step 5b: Check for convergence
            if (abs(x_next - x) < 16'd1) begin
                next_state <= 2'd2; // VERIFY state
            end else begin
                next_state <= 2'd1; // stay in CALC state
            end
        end
        2'd2: begin // VERIFY state
            // Step 6: Implement the verification block
            reg [15:0] tolerance;
            // Step 6a: Set the tolerance for the verification block
            tolerance = 16'd10; // example tolerance
            reg [15:0] p_x_verify;
            // Step 6b: Evaluate the polynomial at the estimated root
            p_x_verify = coeff0 + (coeff1 * x_init) + (coeff2 * (x_init * x_init)) + (coeff3 * (x_init * x_init * x_init));
            // Step 6c: Check if the absolute value of the polynomial is less than the tolerance
            if (abs(p_x_verify) < tolerance) begin
                next_state <= 2'd3; // DONE state
                valid <= 1'b1;
            end else begin
                next_state <= 2'd3; // DONE state
                valid <= 1'b0;
            end
        end
        2'd3: begin // DONE state
            next_state <= 2'd3; // stay in DONE state
        end
    endcase
end

// Step 7: Implement the output logic
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        root <= 16'd0;
        ready <= 1'b0;
    end else if (state == 2'd3) begin
        // Step 7a: Set the ready signal to 1 when the computation is complete
        ready <= 1'b1;
        root <= x_init;
    end
end

// Step 8: Implement the clock and reset logic
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        // Step 8a: Reset all registers to their initial values
        state <= 2'd0;
        root <= 16'd0;
        ready <= 1'b0;
        valid <= 1'b0;
    end
end

// Step 9: Implement the bit-width parameterization
parameter WIDTH = 16;
reg [WIDTH-1:0] x_init_reg;
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        x_init_reg <= {WIDTH{1'b0}};
    end else begin
        x_init_reg <= x_init;
    end
end

endmodule

// Helper module for absolute value calculation
module abs(
    input [15:0] a,
    output [15:0] abs_a
);
always @(*) begin
    // Step 9a: Implement the absolute value calculation
    if (a < 16'd0) begin
        abs_a = ~a + 16'd1;
    end else begin
        abs_a = a;
    end
end
endmodule