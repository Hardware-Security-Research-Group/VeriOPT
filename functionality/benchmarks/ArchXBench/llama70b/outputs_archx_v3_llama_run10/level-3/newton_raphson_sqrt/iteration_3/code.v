// Step 1: Define the Module and Parameters
// Fix: Added parameters N, M, and ITER_MAX to the module definition
// Fix: Used consistent parameter names throughout the code
module sqrt_newton_raphson_fixedpoint #(
    parameter n = 16,  // bit width
    parameter m = 8,   // number of fractional bits
    parameter ITER_MAX = 10  // iteration limit
)(
    input clk,
    input rst,
    input start,
    input [n-1:0] X,
    output reg [n-1:0] sqrt_result,
    output reg ready
);

// Step 2: Implement the Finite State Machine (FSM)
reg [1:0] state;  // IDLE, CALC, DONE
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        state <= 2'd0;  // IDLE
    end else begin
        case (state)
            2'd0: begin  // IDLE
                if (start) begin
                    state <= 2'd1;  // CALC
                end
            end
            2'd1: begin  // CALC
                // Fix: Use ITER_MAX parameter for iteration limit
                if (iteration == ITER_MAX) begin  // iteration limit
                    state <= 2'd2;  // DONE
                end
            end
            2'd2: begin  // DONE
                // Stay in DONE state until reset
            end
        endcase
    end
end

// Step 3: Implement the Input Latching and Initialization
reg [n-1:0] X_reg;
reg [n-1:0] y;
reg [n-1:0] y_next;
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        X_reg <= 0;
        y <= 0;
        y_next <= 0;
    end else if (start) begin
        X_reg <= X;
        // Fix: Use n parameter for bit width
        // Fix: Implement initial estimate correctly
        y <= X_reg[n-1];  // initial estimate
    end
end

// Step 4: Implement the Newton-Raphson Iterative Formula
// Fix: Check for division by zero and overflow conditions
always @(posedge clk) begin
    // Step 8: Implement the Fixed-Point Arithmetic
    // Fix: Use n and m parameters for bit width and fractional bits
    // Fix: Implement fixed-point division
    reg [n-1:0] temp;
    // Fix: Scale X_reg by 2^m for fixed-point division
    if (y != 0 && y <= (1 << (n - m))) begin
        temp = (X_reg << m) / y;
        // Fix: Scale y by 2^m for fixed-point division
        if (temp <= (1 << (n - m))) begin
            y_next <= (y + temp) >> m;
        end else begin
            y_next <= (1 << (n - m));
        end
    end else begin
        y_next <= y;
    end
    if (state == 2'd1) begin  // CALC
        y <= y_next;
    end
end

// Step 5: Implement the Convergence Checking and Iteration Limit
reg [3:0] iteration;
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        iteration <= 0;
    end else if (state == 2'd1) begin  // CALC
        iteration <= iteration + 1;
        // Fix: Use ITER_MAX parameter for iteration limit
        if (iteration == ITER_MAX) begin  // iteration limit
            ready <= 1'b1;
        end
    end
end

// Step 6: Implement the Output and Ready Flag
always @(posedge clk) begin
    if (state == 2'd2) begin  // DONE
        sqrt_result <= y;
        // Fix: Reset ready flag after calculation is complete
        ready <= 1'b0;
    end
end

// Step 7: Implement the Reset Logic
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        ready <= 1'b0;
        state <= 2'd0;
        X_reg <= 0;
        y <= 0;
        y_next <= 0;
        iteration <= 0;
    end
end

// Step 9: Implement the Clocking and Timing
// Fix: Added clocking and timing logic
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        // Reset all registers and variables
        ready <= 1'b0;
        state <= 2'd0;
        X_reg <= 0;
        y <= 0;
        y_next <= 0;
        iteration <= 0;
    end else if (posedge clk) begin
        // Perform calculations on the rising edge of the clock
        case (state)
            2'd0: begin  // IDLE
                if (start) begin
                    state <= 2'd1;  // CALC
                end
            end
            2'd1: begin  // CALC
                // Fix: Use ITER_MAX parameter for iteration limit
                if (iteration == ITER_MAX) begin  // iteration limit
                    state <= 2'd2;  // DONE
                end
            end
            2'd2: begin  // DONE
                // Stay in DONE state until reset
            end
        endcase
    end
end

// Additional logic to handle clock and reset
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        // Reset all registers and variables
    end else begin
        // Perform calculations on the rising edge of the clock
    end
end

// Fix: Added overflow checking
always @(posedge clk) begin
    if (y > (1 << (n - m))) begin
        y <= (1 << (n - m));
    end
end

// Fix: Added underflow checking
always @(posedge clk) begin
    if (y < 1) begin
        y <= 1;
    end
end

endmodule