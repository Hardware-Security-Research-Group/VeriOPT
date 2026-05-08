// Define the booth_multiplier module
module booth_multiplier #(
    parameter N = 8
) (
    input clk,
    input rst,
    input start,
    input signed [N-1:0] A,
    input signed [N-1:0] B,
    output reg signed [2*N-1:0] product,
    output reg ready
);

// Define the PRODUCT_WIDTH and COUNTER_WIDTH parameters
parameter PRODUCT_WIDTH = 2*N;
parameter COUNTER_WIDTH = $clog2(N+1);

// Step 1: Define the internal registers and signals
reg [PRODUCT_WIDTH-1:0] accumulator; // Extended accumulator
reg [N-1:0] multiplicand; // Copy of input A
reg [N-1:0] multiplier; // Copy of input B
reg [COUNTER_WIDTH-1:0] counter; // Iteration counter
reg [1:0] state; // FSM state (IDLE, MULTIPLY, DONE)

// Step 2: Initialize internal registers and signals
initial begin
    accumulator = 0;
    multiplicand = 0;
    multiplier = 0;
    counter = 0;
    state = 0; // IDLE state
    product = 0;
    ready = 0;
end

// Step 3: Implement the Finite State Machine (FSM)
always @(posedge clk or posedge rst) begin
    if (rst) begin
        state <= 0; // IDLE state
    end else begin
        case (state)
            0: begin // IDLE state
                // Wait for start signal and load operands
                if (start) begin
                    multiplicand <= A;
                    multiplier <= B;
                    state <= 1; // MULTIPLY state
                end
            end
            1: begin // MULTIPLY state
                // Execute Booth algorithm iterations
                if (counter == N) begin
                    state <= 2; // DONE state
                end else begin
                    // Perform Booth recoding and update accumulator
                    // Step 4: Implement the Booth algorithm
                    if (multiplier[N-1] == 1 && multiplier[N-2] == 0) begin
                        // Subtract multiplicand
                        accumulator <= accumulator - multiplicand;
                    end else if (multiplier[N-1] == 0 && multiplier[N-2] == 1) begin
                        // Add multiplicand
                        accumulator <= accumulator + multiplicand;
                    end
                    // Shift multiplier and accumulator
                    multiplier <= {multiplier[N-2], multiplier[N-1:1]};
                    multiplicand <= {multiplicand[N-2], multiplicand[N-1:1]};
                    counter <= counter + 1;
                end
            end
            2: begin // DONE state
                // Assert ready signal and output result
                product <= accumulator;
                ready <= 1;
            end
        endcase
    end
end

// Step 5: Handle edge cases and overflow conditions
always @(*) begin
    // Check for maximum negative values
    if (A == -2**(N-1) || B == -2**(N-1)) begin
        // Handle overflow conditions
        product <= {1'b1, {2*N-1{1'b0}}};
    end
end

// Step 6: Implement the reset behavior
always @(posedge rst) begin
    // Clear internal registers and signals
    accumulator <= 0;
    multiplicand <= 0;
    multiplier <= 0;
    counter <= 0;
    state <= 0; // IDLE state
    product <= 0;
    ready <= 0;
end

// Step 7: Implement the timing behavior
always @(posedge clk) begin
    // Require N+1 clock cycles for N-bit multiplication
    if (state == 2) begin // DONE state
        ready <= 1;
    end else begin
        ready <= 0;
    end
end

endmodule