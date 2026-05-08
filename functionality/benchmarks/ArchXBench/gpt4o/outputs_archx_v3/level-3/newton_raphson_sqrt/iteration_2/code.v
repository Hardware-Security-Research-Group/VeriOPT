// Step 1: Define the module and its parameters
// Define the parameters N, M, and ITER_MAX
module sqrt_newton_raphson_fixedpoint #(
    parameter N = 16, // Define parameter N
    parameter M = 8, // Define parameter M
    parameter ITER_MAX = 10 // Define parameter ITER_MAX
)(
    input clk,
    input rst,
    input start,
    input [N-1:0] X,
    output reg [N-1:0] sqrt_result,
    output reg ready
);

// Step 2: Implement the finite state machine (FSM)
// Define states as parameters
parameter IDLE = 2'd0, CALC = 2'd1, DONE = 2'd2;
reg [1:0] state;
reg [1:0] next_state;

// Step 3: Implement the input latching and initialization
// Latch the input X when the start signal is activated
reg [N-1:0] X_reg;
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        X_reg <= {N{1'b0}};
    end else if (start) begin
        X_reg <= X;
    end
end

// Initialize the square root estimate y to 1 when the start signal is activated
reg [31:0] y;
reg [31:0] y_next;
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        y <= 32'd1;
    end else if (start) begin
        y <= 32'd1;
    end
end

// Step 4: Implement the Newton-Raphson iteration
// Implement the iterative formula using fixed-point arithmetic
reg [31:0] temp1;
reg [31:0] temp2;
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        y_next <= 32'd0;
    end else if (state == CALC) begin
        // Perform fixed-point arithmetic using multiplication and division
        temp1 <= X_reg * 65536;
        temp2 <= y / 65536;
        y_next <= (y + temp1 / temp2) / 2;
        y <= y_next;
    end
end

// Step 5: Implement the convergence checking
// Define a threshold value as a parameter
parameter threshold = 10;
reg converge;
reg [3:0] iteration;
// Define a custom abs function
function [31:0] abs;
  input [31:0] a;
  if (a < 0) begin
    abs = -a;
  end else begin
    abs = a;
  end
endfunction
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        converge <= 1'd0;
        iteration <= 4'd0;
    end else if (state == CALC) begin
        iteration <= iteration + 1'd1;
        // Check for convergence using the threshold value
        if (abs(y_next - y) < threshold || iteration == ITER_MAX) begin
            converge <= 1'd1;
        end else begin
            converge <= 1'd0;
        end
    end
end

// Step 6: Implement the output generation
// Generate the output sqrt_result in fixed-point format
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        sqrt_result <= {N{1'b0}};
        ready <= 1'd0;
    end else if (state == DONE) begin
        // Output the final estimate in fixed-point format
        sqrt_result <= y[N-1:0];
        ready <= 1'd1;
    end else begin
        ready <= 1'd0;
    end
end

// Step 7: Implement the reset logic
// Reset all registers to their initial values
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        state <= IDLE;
        X_reg <= {N{1'b0}};
        y <= 32'd1;
        converge <= 1'd0;
        sqrt_result <= {N{1'b0}};
        ready <= 1'd0;
        iteration <= 4'd0;
    end
end

// Step 8: Implement the fixed-point arithmetic
// Already implemented in the Newton-Raphson iteration

// Step 9: Implement the clocking and timing
// Assume a clock frequency of 100 MHz

// Step 10: Implement the next state logic
// Next state logic
always @(*) begin
    case (state)
        IDLE: begin
            if (start) begin
                next_state <= CALC;
            end else begin
                next_state <= IDLE;
            end
        end
        CALC: begin
            if (converge) begin
                next_state <= DONE;
            end else begin
                next_state <= CALC;
            end
        end
        DONE: begin
            next_state <= DONE;
        end
    endcase
end

// Update the state register
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        state <= IDLE;
    end else begin
        state <= next_state;
    end
end

endmodule