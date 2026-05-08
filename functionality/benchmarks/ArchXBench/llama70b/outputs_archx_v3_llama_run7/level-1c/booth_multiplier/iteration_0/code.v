// Step 1: Define the module and its parameters
module booth_multiplier #(
    parameter N = 8,
    parameter PRODUCT_WIDTH = 2 * N,
    parameter COUNTER_WIDTH = $clog2(N + 1)
) (
    input clk,
    input rst,
    input start,
    input signed [N-1:0] A,
    input signed [N-1:0] B,
    output reg signed [PRODUCT_WIDTH-1:0] product,
    output reg ready
);

// Step 2: Initialize internal registers and signals
reg [PRODUCT_WIDTH:0] accumulator; // extended accumulator (A + Q + Q-1)
reg [N-1:0] multiplicand; // copy of input A
reg [N-1:0] multiplier; // copy of input B
reg [COUNTER_WIDTH-1:0] counter; // iteration counter
reg [1:0] state; // FSM state (IDLE, MULTIPLY, DONE)

// Step 3: Implement the finite state machine (FSM)
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Reset state machine to IDLE state
        state <= 2'b00;
    end else begin
        case (state)
            2'b00: begin // IDLE state
                if (start) begin
                    // Load operands and initialize counter
                    multiplicand <= A;
                    multiplier <= B;
                    counter <= 0;
                    state <= 2'b01;
                end
            end
            2'b01: begin // MULTIPLY state
                if (counter == N) begin
                    // Done with multiplication, assert ready signal
                    state <= 2'b10;
                end else begin
                    // Increment counter and update state
                    counter <= counter + 1;
                end
            end
            2'b10: begin // DONE state
                // Wait for start signal to go low before returning to IDLE state
                if (~start) begin
                    state <= 2'b00;
                end
            end
        endcase
    end
end

// Step 4: Implement the Booth multiplication algorithm
always @(posedge clk) begin
    if (state == 2'b01) begin
        // Implement Booth recoding logic
        case ({multiplier[0], multiplier[1]})
            2'b00, 2'b11: begin
                // No operation, just shift
                accumulator <= {accumulator[PRODUCT_WIDTH], accumulator[PRODUCT_WIDTH:1]};
            end
            2'b01: begin
                // Add multiplicand
                accumulator <= accumulator + {multiplicand, 1'b0};
            end
            2'b10: begin
                // Subtract multiplicand
                accumulator <= accumulator - {multiplicand, 1'b0};
            end
        endcase
        // Update multiplier
        multiplier <= {multiplier[N-2:0], 1'b0};
    end
end

// Step 5: Implement the iteration counter and multiplicand/multiplier registers
always @(posedge clk) begin
    if (state == 2'b01) begin
        // Update counter, multiplicand, and multiplier registers
        counter <= counter + 1;
        multiplicand <= multiplicand;
        multiplier <= multiplier;
    end else if (state == 2'b00) begin
        // Reset counter, multiplicand, and multiplier registers
        counter <= 0;
        multiplicand <= 0;
        multiplier <= 0;
    end
end

// Step 6: Implement the output logic
always @(posedge clk) begin
    if (state == 2'b10) begin
        // Output product and assert ready signal
        product <= accumulator[PRODUCT_WIDTH-1:0];
        ready <= 1'b1;
    end else begin
        ready <= 1'b0;
    end
end

// Step 7: Implement the reset logic
always @(posedge rst) begin
    // Reset internal registers and state machine
    accumulator <= 0;
    multiplicand <= 0;
    multiplier <= 0;
    counter <= 0;
    state <= 2'b00;
    product <= 0;
    ready <= 1'b0;
end

// Step 8: Implement the timing behavior
always @(posedge clk) begin
    if (start) begin
        // Pulse start signal for one clock cycle
        start <= 1'b0;
    end
    // Ensure the multiplier requires N+1 clock cycles for N-bit multiplication
    if (state == 2'b01 && counter == N) begin
        state <= 2'b10;
    end
end

endmodule