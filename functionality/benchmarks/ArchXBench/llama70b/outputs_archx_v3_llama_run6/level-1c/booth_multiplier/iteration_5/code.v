// Define the Booth multiplier module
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

// Define the parameters
parameter PRODUCT_WIDTH = 2*N;
parameter COUNTER_WIDTH = $clog2(N+1);

// Step 1: Design the Finite State Machine (FSM)
// Define the internal registers and signals
reg signed [2*N:0] accumulator;
reg signed [N-1:0] multiplicand;
reg signed [N-1:0] multiplier;
reg [N-1:0] multiplier_reg; // Register to store the multiplier
reg [COUNTER_WIDTH-1:0] counter;
reg [1:0] state; // 0: IDLE, 1: MULTIPLY, 2: DONE
parameter IDLE = 2'b00;
parameter MULTIPLY = 2'b01;
parameter DONE = 2'b10;

// Step 1a: Reset the state machine to IDLE state on reset
// Step 1b: Transition to MULTIPLY state on start signal
// Step 1c: Transition to DONE state after multiplication
// Step 1d: Stay in the current state otherwise
always @(posedge clk or posedge rst) begin
    if (rst) begin
        state <= IDLE;
    end
    else if (start && state == IDLE) begin
        state <= MULTIPLY;
    end
    else if (state == MULTIPLY && counter == N) begin
        state <= DONE;
    end
    else begin
        state <= state;
    end
end

// Step 2: Implement the Booth Recoding Logic
reg [N-1:0] prev_multiplier;
always @(posedge clk) begin
    prev_multiplier <= multiplier_reg;
end
wire [1:0] booth_recoding;
assign booth_recoding = (multiplier_reg[N-1] == 1 && prev_multiplier[N-1] == 0)? 2'b01 :
                         (multiplier_reg[N-1] == 0 && prev_multiplier[N-1] == 1)? 2'b10 :
                         2'b00;

// Handle the case where the multiplier is negative
reg signed [N-1:0] multiplicand_reg;
always @(posedge clk) begin
    if (start && state == IDLE) begin
        // Handle negative multiplier
        multiplicand_reg <= (B[N-1] == 1)? -A : A;
    end
end

// Step 3: Implement the Multiplication Logic
// Step 3a: Initialize the accumulator and multiplicand on start
// Step 3b: Perform the multiplication operation
always @(posedge clk) begin
    if (start && state == IDLE) begin
        // Step 3a: Initialize the accumulator and multiplicand on start
        accumulator <= 0;
        multiplier_reg <= B;
    end
    else if (state == MULTIPLY) begin
        // Step 3b: Perform the multiplication operation
        case (booth_recoding)
            2'b00: begin
                // No operation, just shift the accumulator
                accumulator <= {accumulator[2*N-1], accumulator[2*N-1:1]};
                multiplier_reg <= {multiplier_reg[N-2:0], 1'b0}; // Shift the multiplier to the right
            end
            2'b01: begin
                // Add the multiplicand to the accumulator
                if (accumulator + multiplicand_reg > (1 << (2*N-1)) - 1) begin
                    // Handle overflow
                    accumulator <= (1 << (2*N-1)) - 1;
                end
                else if (accumulator + multiplicand_reg < -(1 << (2*N-1))) begin
                    // Handle underflow
                    accumulator <= -(1 << (2*N-1));
                end
                else begin
                    accumulator <= accumulator + multiplicand_reg;
                end
                multiplier_reg <= {multiplier_reg[N-2:0], 1'b0}; // Shift the multiplier to the right
            end
            2'b10: begin
                // Subtract the multiplicand from the accumulator
                if (accumulator - multiplicand_reg > (1 << (2*N-1)) - 1) begin
                    // Handle overflow
                    accumulator <= (1 << (2*N-1)) - 1;
                end
                else if (accumulator - multiplicand_reg < -(1 << (2*N-1))) begin
                    // Handle underflow
                    accumulator <= -(1 << (2*N-1));
                end
                else begin
                    accumulator <= accumulator - multiplicand_reg;
                end
                multiplier_reg <= {multiplier_reg[N-2:0], 1'b0}; // Shift the multiplier to the right
            end
        endcase
    end
end

// Step 4: Implement the Counter and Iteration Logic
// Step 4a: Initialize the counter on start
// Step 4b: Increment the counter on each iteration
// Step 4c: Reset the counter when the multiplication is complete
always @(posedge clk) begin
    if (start && state == IDLE) begin
        counter <= 0;
    end
    else if (state == MULTIPLY) begin
        counter <= counter + 1;
    end
    else if (state == DONE) begin
        counter <= 0;
    end
end

// Step 5: Implement the Ready Signal and Product Output
// Step 5a: Assert the ready signal when the multiplication is complete
// Step 5b: Deassert the ready signal otherwise
// Step 5c: Output the product result
always @(posedge clk) begin
    if (state == DONE) begin
        ready <= 1;
    end
    else begin
        ready <= 0;
    end
    product <= accumulator[2*N-1:0];
end

// Step 6: Implement the Reset Logic
// Step 6a: Reset the internal registers and signals
always @(posedge rst) begin
    // Reset the internal registers and signals
    accumulator <= 0;
    multiplicand_reg <= 0;
    multiplier_reg <= {N{1'b0}};
    counter <= 0;
    state <= IDLE;
    ready <= 0;
end

// Step 7: Implement the Configurable Bit-Width Logic
// This is already implemented using parameterized modules and signals

endmodule