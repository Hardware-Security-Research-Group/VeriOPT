// Step 1: Parameter Declaration and Module Definition
module sqrt_newton_raphson_fixedpoint #(
    parameter N = 16,  // bit-width
    parameter M = 8,   // fractional bits
    parameter ITER_MAX = 10  // maximum number of iterations
)(
    input clk,
    input rst,
    input start,
    input [N-1:0] X,
    output reg [N-1:0] sqrt_result,
    output reg ready
);

// Step 2: Finite State Machine (FSM) Design
reg [1:0] state;  // 3-state FSM: IDLE, CALC, DONE
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        state <= 2'b00;  // IDLE state
    end else begin
        case (state)
            2'b00: begin  // IDLE state
                // Step 2.1: Transition from IDLE to CALC state
                if (start) begin
                    state <= 2'b01;  // transition to CALC state
                end
            end
            2'b01: begin  // CALC state
                // Step 5: Convergence Checking and Iteration Limit
                if (converged || (iteration_count >= ITER_MAX)) begin
                    state <= 2'b10;  // transition to DONE state
                end
            end
            2'b10: begin  // DONE state
                // no transition, stay in DONE state
                if (rst) begin
                    state <= 2'b00;  // reset to IDLE state
                end
            end
        endcase
    end
end

// Step 3: Input Latching and Initialization
reg [N-1:0] X_reg;
always @(posedge clk) begin
    if (start) begin
        // Step 3.1: Latch input X
        X_reg <= X;  // latch input X
    end
end
reg [N-1:0] y;  // square root approximation
always @(posedge clk) begin
    if (start) begin
        // Step 3.2: Initialize y to 1
        y <= 1;  // initialize y to 1
    end
end

// Step 4: Fixed-Point Arithmetic Implementation
reg [N+M-1:0] temp;  // temporary variable for calculations
always @(posedge clk) begin
    if (state == 2'b01) begin
        // Step 4.1: Newton-Raphson formula: y_{n+1} = (y_n + (X / y_n)) / 2
        temp <= (y + (X_reg << M) / (y << M)) >> 1;
        // Step 4.2: Handle overflow and underflow conditions
        if (temp >= (1 << (N+M-1))) begin
            temp <= (1 << (N+M-1)) - 1;  // handle overflow
        end else if (temp < 0) begin
            temp <= 0;  // handle underflow
        end
        y <= temp[N-1:0];  // update y
    end
end

// Step 5: Convergence Checking and Iteration Limit
reg converged;
reg [7:0] iteration_count;  // iteration counter
always @(posedge clk) begin
    if (rst) begin
        // Fix: Reset iteration counter and converged signal
        iteration_count <= 0;
        converged <= 1'b0;
    end else if (start) begin
        // Fix: Reset iteration counter when start signal is asserted
        iteration_count <= 0;
    end else if (state == 2'b01) begin
        // Step 5.1: Convergence check: y_{n+1} - y_n < epsilon
        converged <= (temp[N-1:0] - y) < (1 << (M-1));
        // Step 5.2: Increment iteration counter
        iteration_count <= iteration_count + 1;
    end else begin
        iteration_count <= 0;  // reset iteration counter
    end
end

// Step 6: Output Generation and Ready Signal
always @(posedge clk) begin
    if (state == 2'b10) begin
        // Step 6.1: Generate final square root approximation
        sqrt_result <= y;  // output final square root approximation
        ready <= 1'b1;  // assert ready signal
        // Fix: Reset timeout counter
        timeout_counter <= 0;
    end else begin
        ready <= 1'b0;  // deassert ready signal
    end
end

// Step 7: Reset and Clocking
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        // Step 7.1: Reset internal registers
        X_reg <= 0;  // reset X_reg
        y <= 0;  // reset y
        temp <= 0;  // reset temp
        sqrt_result <= 0;  // reset output
        ready <= 1'b0;  // reset ready signal
    end
end

// Add a timeout counter
reg [31:0] timeout_counter;
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        // Fix: Reset timeout counter
        timeout_counter <= 0;
    end else begin
        // Fix: Increment timeout counter
        timeout_counter <= timeout_counter + 1;
        if (timeout_counter >= 1000000) begin
            // Fix: Handle timeout condition
            $display("Timeout: Simulation has timed out");
            $finish;
        end
    end
end

endmodule