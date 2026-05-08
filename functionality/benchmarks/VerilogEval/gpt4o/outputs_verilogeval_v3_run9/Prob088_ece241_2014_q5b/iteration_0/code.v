module TopModule (
    input clk,
    input areset,
    input x,
    output reg z
);

// State Encoding using One-Hot Encoding
parameter A = 2'b01;  // State A
parameter B = 2'b10;  // State B

// Register to hold the current state
reg [1:0] state;

// Step 4: Asynchronous Reset Logic
always @(posedge clk or posedge areset) begin
    if (areset)
        // Reset to state A
        state <= A;
    else
        // Update state to next state
        state <= next_state;
end

// Step 5: State Transition Logic
reg [1:0] next_state;
always @(*) begin
    case (state)
        A: begin
            if (x == 0)
                next_state = A;  // Remain in state A
            else
                next_state = B;  // Transition to state B
        end
        B: begin
            if (x == 0)
                next_state = B;  // Remain in state B
            else
                next_state = B;  // Remain in state B
        end
        default: next_state = A; // Default state
    endcase
end

// Step 6: Output Logic
always @(*) begin
    case (state)
        A: begin
            if (x == 0)
                z = 0;  // Output z = 0
            else
                z = 1;  // Output z = 1
        end
        B: begin
            if (x == 0)
                z = 1;  // Output z = 1
            else
                z = 0;  // Output z = 0
        end
        default: z = 0; // Default output
    endcase
end

endmodule