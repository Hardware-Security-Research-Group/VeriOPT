// Step 1: Define the Module and Parameters
module sqrt_newton_raphson_fixedpoint #(
    parameter n = 16,  // bit width
    parameter m = 8   // number of fractional bits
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
                // Step 6: Implement the Output and Ready Flag
                if (ready) begin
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
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        X_reg <= 0;
        y <= 0;
    end else if (start) begin
        X_reg <= X;
        y <= X_reg[n-1];  // initial estimate
    end
end

// Step 4: Implement the Newton-Raphson Iterative Formula
reg [n-1:0] y_next;
always @(posedge clk) begin
    // Step 8: Implement the Fixed-Point Arithmetic
    y_next <= (y + (X_reg / y)) / 2;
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
        if (iteration == 15) begin  // iteration limit
            ready <= 1'b1;
        end
    end
end

// Step 6: Implement the Output and Ready Flag
always @(posedge clk) begin
    if (state == 2'd2) begin  // DONE
        sqrt_result <= y;
    end
end

// Step 7: Implement the Reset Logic
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        ready <= 1'b0;
    end else if (start) begin
        ready <= 1'b0;
    end
end

// Step 9: Implement the Clocking and Timing
always @(posedge clk) begin
    // No additional clocking logic required
end

endmodule