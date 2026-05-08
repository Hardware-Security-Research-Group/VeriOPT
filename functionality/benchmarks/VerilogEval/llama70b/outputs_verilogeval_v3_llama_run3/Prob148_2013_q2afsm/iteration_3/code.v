// Step 1: Define the Module Interface
module TopModule(
    input clk, 
    input resetn, 
    input [2:0] r, 
    output reg [2:0] g // Declare g as a reg instead of a wire to allow assignment
);

// Step 2: Define the State Encoding
parameter A = 2'b00;
parameter B = 2'b01;
parameter C = 2'b10;

// Step 3: Implement the State Table
reg [1:0] state, next_state;

// Implement the state table using a case statement
always @(*) begin
    // Handle each state transition based on the input signals r and the current state
    case (state)
        A: begin
            // Transition to B if r0 = 1
            if (r[0] == 1) next_state = B;
            // Transition to C if r0 = 0 and r1 = 1
            else if (r[1] == 1) next_state = C;
            // Transition to A if r0 = 0, r1 = 0, and r2 = 1
            else if (r[2] == 1) next_state = A;
            // Stay in A if no other conditions are met
            else next_state = A;
        end
        B: begin
            // Stay in B if r0 = 1
            if (r[0] == 1) next_state = B;
            // Transition to A if r0 = 0
            else next_state = A;
        end
        C: begin
            // Stay in C if r1 = 1
            if (r[1] == 1) next_state = C;
            // Transition to A if r1 = 0
            else next_state = A;
        end
        default: next_state = A;
    endcase
end

// Step 4: Implement the State Flip-Flops
// Update the state register on the positive edge of the clock
always @(posedge clk) begin
    // Reset the state to A if resetn = 0
    if (~resetn) begin
        state <= A;
        // Initialize output g to 0 during reset
        g <= 3'b000; // Initialize g to 0 during reset to avoid any potential issues
    end
    // Update the state based on the state table
    else state <= next_state;
end

// Step 5: Implement the Output Logic
// Define the output signals g based on the current state
always @(*) begin
    // Update g based on the current state
    case (state)
        B: g = 3'b100; // Update g to 100 when state is B
        C: g = 3'b010; // Update g to 010 when state is C
        default: g = 3'b000; // Update g to 000 when state is A
    endcase
end

// Step 6: Implement the Priority Logic
// The priority logic is already handled in the state table, so no additional code is needed

endmodule