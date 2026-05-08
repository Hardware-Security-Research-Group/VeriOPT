// Step 1: Define the Module Interface
module TopModule(
    input clk, 
    input resetn, 
    input [2:0] r, 
    output [2:0] g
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
always @(posedge clk or negedge resetn) begin
    // Reset the state to A if resetn = 0
    if (~resetn) state <= A;
    // Update the state based on the state table
    else state <= next_state;
end

// Step 5: Implement the Output Logic
// Define the output signals g based on the current state
assign g[0] = (state == B); // g0 = 1 in state B
assign g[1] = (state == C); // g1 = 1 in state C
assign g[2] = 1'b0; // g2 = 0 in all states

// Step 6: Implement the Priority Logic
// The priority logic is already handled in the state table, so no additional code is needed

endmodule