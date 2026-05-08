// Step 1: Define the Module and Parameters
module TopModule(
    input clk,
    input resetn,
    input [2:0] r,
    output reg [2:0] g
);

// Define parameters for the state codes
parameter A = 2'b00;
parameter B = 2'b01;
parameter C = 2'b10;
parameter D = 2'b11;

// Step 2: Declare the State Register and Next State Logic
reg [1:0] state; // Declare a register to hold the current state
reg [1:0] next_state; // Declare a register to hold the next state

// Step 3: Implement the State Table
always @(*) begin
    // Use a case statement to describe the state transitions
    case (state)
        A: begin
            // Fix: Added priority system for requests
            // Priority 1: r[0]
            if (r[0] == 1) next_state = B;
            // Priority 2: r[1]
            else if (r[1] == 1) next_state = C;
            // Priority 3: r[2]
            else if (r[2] == 1) next_state = D;
            // Otherwise, stay in state A
            else next_state = A;
        end
        B: begin
            // If r[0] is high, stay in state B
            if (r[0] == 1) next_state = B;
            // Otherwise, transition to state A
            else next_state = A;
        end
        C: begin
            // If r[1] is high, stay in state C
            if (r[1] == 1) next_state = C;
            // Otherwise, transition to state A
            else next_state = A;
        end
        D: begin
            // If r[2] is high, stay in state D
            if (r[2] == 1) next_state = D;
            // Otherwise, transition to state A
            else next_state = A;
        end
    endcase
end

// Step 4: Implement the State Flip-Flops
always @(posedge clk or negedge resetn) begin
    // Step 6: Implement the Reset Logic
    if (~resetn) state <= A; // Reset the state to A when resetn is low
    else state <= next_state; // Update the state based on the next state logic
end

// Step 5: Define the Output Logic
always @(*) begin
    // Use a case statement to describe the output signals based on the current state
    case (state)
        A: g <= 3'b000; // Output 000 when in state A
        B: g <= 3'b100; // Output 100 when in state B
        C: g <= 3'b010; // Output 010 when in state C
        D: g <= 3'b001; // Output 001 when in state D
    endcase
end

endmodule