// Step 1: Define the parameters and signals
module gradient_descent_poly #(
    parameter n = 16,  // Total number of bits
    parameter m = 8   // Number of fractional bits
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

// Step 2: Implement the finite state machine (FSM)
reg [1:0] state;  // IDLE, CALC, DONE
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Step 3: Reset the FSM to IDLE state
        state <= 2'b00;  // IDLE
    end else begin
        case (state)
            2'b00: begin  // IDLE
                if (start) begin
                    // Step 4: Transition to CALC state
                    state <= 2'b01;  // CALC
                end else begin
                    state <= 2'b00;  // IDLE
                end
            end
            2'b01: begin  // CALC
                // Step 5: Compute the derivative and update x
                // TODO: Add derivative computation and update logic here
                if (/* convergence condition */) begin
                    // Step 6: Transition to DONE state
                    state <= 2'b10;  // DONE
                end else begin
                    state <= 2'b01;  // CALC
                end
            end
            2'b10: begin  // DONE
                // Step 7: Output the final result and assert ready flag
                ready <= 1'b1;
                state <= 2'b10;  // DONE
            end
        endcase
    end
end

// Step 3: Implement the derivative computation
wire signed [n-1:0] derivative;
assign derivative = ((2 * a * x) >>> m) + b;

// Step 4: Implement the iterative update
reg signed [n-1:0] x_reg;
always @(posedge clk or posedge rst) begin
    if (rst) begin
        x_reg <= 0;
    end else if (state == 2'b01) begin
        // Step 5: Update x using the recurrence relation
        x_reg <= x_reg - alpha * derivative;
    end else begin
        x_reg <= x_reg;
    end
end

// Step 6: Implement the output logic
always @(posedge clk or posedge rst) begin
    if (rst) begin
        x_next <= 0;
        ready <= 0;
    end else if (state == 2'b10) begin
        // Step 7: Output the final result and assert ready flag
        x_next <= x_reg;
        ready <= 1'b1;
    end else begin
        x_next <= x_next;
        ready <= ready;
    end
end

// Step 7: Implement the reset logic
always @(posedge rst) begin
    // Step 8: Reset the internal registers and FSM
    state <= 2'b00;  // IDLE
    x_reg <= 0;
    x_next <= 0;
    ready <= 0;
end

endmodule