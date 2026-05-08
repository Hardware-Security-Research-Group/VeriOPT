module TopModule(
    input clk,
    input areset,
    input in,
    output reg out
);

// Step 1: Define the states and their corresponding binary values
parameter A = 2'b00;
parameter B = 2'b01;
parameter C = 2'b10;
parameter D = 2'b11;

// Step 2: Declare the module and its ports
// (Already done in the module declaration)

// Step 3: Declare the state register and its next state logic
reg [1:0] state = A; // Initialize the state register to the initial state A
reg [1:0] next_state; // Next state

// Step 4: Implement the state transition logic
always @(*) begin
    // Implement the next state logic based on the current state and the input in
    case (state)
        A: begin
            // If in = 0, next state is A
            // If in = 1, next state is B
            if (in == 1'b0) next_state = A;
            else next_state = B;
        end
        B: begin
            // If in = 0, next state is C
            // If in = 1, next state is B
            if (in == 1'b0) next_state = C;
            else next_state = B;
        end
        C: begin
            // If in = 0, next state is A
            // If in = 1, next state is D
            if (in == 1'b0) next_state = A;
            else next_state = D;
        end
        D: begin
            // If in = 0, next state is C
            // If in = 1, next state is B
            if (in == 1'b0) next_state = C;
            else next_state = B;
        end
    endcase
end

// Step 5: Implement the output logic
always @(*) begin
    // Implement the output logic based on the current state
    case (state)
        A, B, C: out = 1'b0;
        D: out = 1'b1;
    endcase
end

// Step 6: Add the asynchronous reset logic
// Synchronize the reset signal with the clock
reg areset_sync;
always @(posedge clk or negedge areset) begin
    if (~areset) areset_sync <= 1'b0;
    else areset_sync <= 1'b1;
end

// Update the state on the positive edge of the clock
// and reset the state to A when areset_sync is low
always @(posedge clk or negedge areset_sync) begin
    if (~areset_sync) begin
        // Reset the state to A when areset_sync is low
        state <= A;
    end else begin
        // Update the state on the positive edge of the clock
        state <= next_state;
    end
end

endmodule