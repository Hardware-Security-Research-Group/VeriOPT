// Step 1: Module Declaration and Parameterization
module sqrt_newton_raphson_fixedpoint #(
    parameter N = 16, // Input width
    parameter M = 8, // Fractional bits
    parameter ITER_MAX = 10 // Iteration limit
)(
    input clk,
    input rst,
    input start,
    input [N-1:0] X, // Input number (N-bit unsigned, with M fractional bits)
    output reg [N-1:0] sqrt_result, // Calculated square root (N-bit unsigned, with M fractional bits)
    output reg ready
);

// Step 2: Input Latching and Initialization
reg [N-1:0] X_reg; // Latched input number
reg [N-1:0] y; // Square root approximation
reg start_sync; // Synchronized start signal
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        X_reg <= 0;
        y <= 1; // Initialize square root approximation to 1
        start_sync <= 0;
    end else begin
        start_sync <= start; // Synchronize start signal with clock
        if (start_sync) begin
            X_reg <= X; //Latch input number when start signal is activated
            // Fix: Handle zero input
            if (X == 0) begin
                y <= 0; // Handle zero input
            end else begin
                y <= 1; // Initialize square root approximation to 1
            end
        end
    end
end

// Step 3: Finite State Machine (FSM) Implementation
reg [1:0] state; // Current state of the FSM
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        state <= 2'b00; // IDLE state
    end else begin
        case (state)
            2'b00: // IDLE state
                if (start_sync) begin
                    // Fix: Handle zero input in the FSM logic
                    if (X == 0) begin
                        state <= 2'b10; // Transition to DONE state immediately
                    end else begin
                        state <= 2'b01; // Transition to CALC state
                    end
                end
            2'b01: // CALC state
                if (y == (y + (X_reg << M) / y) / 2) begin // Convergence checking
                    state <= 2'b10; // Transition to DONE state
                end else if (iteration >= ITER_MAX) begin // Iteration limit
                    state <= 2'b10; // Transition to DONE state
                end
            2'b10: // DONE state
                state <= 2'b10; // Stay in DONE state
        endcase
    end
end

// Step 4: Newton-Raphson Iterative Calculation
reg [N*2-1:0] temp; // Temporary result for Newton-Raphson calculation
always @(posedge clk) begin
    if (state == 2'b01) begin
        // Fix: Handle division by zero
        if (y != 0 && X_reg != 0) begin
            temp <= (y + (X_reg << M) / y) / 2; // Newton-Raphson calculation
            y <= temp[N-1:0]; // Update square root approximation
        end else begin
            y <= 0; // Handle division by zero
        end
    end
end

// Step 5: Convergence Checking and Iteration Limit
reg [3:0] iteration; // Iteration counter
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        iteration <= 0;
    end else if (state == 2'b00) begin
        // Fix: Reset iteration counter to zero when the FSM transitions back to the IDLE state
        iteration <= 0;
    end else if (state == 2'b01) begin
        iteration <= iteration + 1;
        if (iteration >= ITER_MAX) begin // Iteration limit
            state <= 2'b10; // Transition to DONE state
        end
    end
end

// Step 6: Output Generation and Ready Flag
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        sqrt_result <= 0;
        ready <= 0;
    end else if (state == 2'b10) begin
        sqrt_result <= y; // Output calculated square root
        ready <= 1; // Assert ready flag
    end
end

// Step 7: Reset and Clocking
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        // Reset internal registers and FSM state
        X_reg <= 0;
        y <= 1;
        state <= 2'b00;
        iteration <= 0;
        sqrt_result <= 0;
        ready <= 0;
    end
end

// Step 8: Fixed-Point Arithmetic and Scaling
// Implemented using Verilog's built-in operators and bit-width manipulation
// No additional code required for this step

// Step 9: Parameterization and Configuration
// Implemented using parameters N, M, and ITER_MAX
// No additional code required for this step

// Fix: Added checks to handle division by zero and zero input
// Fix: Synchronized start signal with clock
// Fix: Implemented convergence checking and iteration limit
// Fix: Reset iteration counter to zero when the FSM transitions back to the IDLE state

endmodule