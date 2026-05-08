// Step 1: Define Parameters and Signals
module sqrt_newton_raphson_fixedpoint(
    input clk,
    input rst,
    input start,
    input [15:0] X, // 16-bit input with 8 fractional bits
    output reg [15:0] sqrt_result,
    output reg ready
);

// Step 2: Implement Finite State Machine (FSM)
parameter IDLE = 2'b00;
parameter CALC = 2'b01;
parameter DONE = 2'b10;
reg [1:0] state;
reg [1:0] next_state;

// Step 3: Implement Input Latching and Initialization
reg [15:0] X_reg;
always @(posedge clk or negedge rst) begin
    if (!rst) begin // Step 7: Implement Reset Logic
        X_reg <= 16'd0;
    end else if (start) begin
        X_reg <= X; // Step 3: Latch the input X when start is asserted
    end
end

// Step 4: Implement Newton-Raphson Iterative Formula
reg [31:0] y; // 32-bit register for intermediate calculations
reg [31:0] y_next;
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        y <= 32'd1; // Initialize y to 1
    end else if (state == CALC) begin
        y_next = (y + (X_reg * 256 / y)) / 2; // Step 4: Implement Newton-Raphson iterative formula
        y <= y_next;
    end
end

// Step 5: Implement Convergence Checking
reg [15:0] y_prev;
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        y_prev <= 16'd0;
    end else if (state == CALC) begin
        y_prev <= y[15:0]; // Store the previous value of y
    end
end
reg convergence;
always @(*) begin
    if (y[15:0] == y_prev) begin // Step 5: Check for convergence
        convergence = 1'b1;
    end else begin
        convergence = 1'b0;
    end
end

// Step 6: Implement Output Generation
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        sqrt_result <= 16'd0;
        ready <= 1'b0;
    end else if (state == DONE) begin
        sqrt_result <= y[15:0]; // Step 6: Generate the output sqrt_result
        ready <= 1'b1;
    end
end

// Step 2: Implement Finite State Machine (FSM)
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        state <= IDLE; // Step 7: Implement Reset Logic
    end else begin
        state <= next_state;
    end
end
always @(*) begin
    case (state)
        IDLE: begin
            if (start) begin
                next_state = CALC; // Step 2: Transition from IDLE to CALC when start is asserted
            end else begin
                next_state = IDLE;
            end
        end
        CALC: begin
            if (convergence) begin
                next_state = DONE; // Step 2: Transition from CALC to DONE when convergence is reached
            end else begin
                next_state = CALC;
            end
        end
        DONE: begin
            next_state = DONE; // Step 2: Stay in DONE state until reset
        end
    endcase
end

endmodule