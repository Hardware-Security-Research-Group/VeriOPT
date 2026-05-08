// Step 1: Define the Module Interface
module TopModule(
    input  clk, 
    input  areset, 
    input  in, 
    output reg out
);

// Step 2: Define the State Encoding
parameter A = 2'b00; // State A
parameter B = 2'b01; // State B
parameter C = 2'b10; // State C
parameter D = 2'b11; // State D

// Step 3: Implement the State Transition Logic
reg [1:0] current_state; // Current state register
reg [1:0] next_state; // Next state register
// Fix: Explicitly declare next_state as a reg

// Step 4: Implement the Output Logic
always @(*) begin
    // Determine the output value based on the current state
    case (current_state)
        A: out = 1'b0;
        B: out = 1'b0;
        C: out = 1'b0;
        D: out = 1'b1;
        default: out = 1'b0;
    endcase
end

// Step 5: Implement the Reset Logic
// Fix: Use a separate always block to handle the reset logic
always @(negedge areset) begin
    // Reset the state to A (2'b00)
    current_state <= A;
end

// Step 6: Implement the State Transition Logic
// Fix: Use a separate always block to handle the state transition logic
always @(posedge clk) begin
    if (areset) begin // Check if reset is inactive
        // Determine the next state based on the current state and input value
        case (current_state)
            A: begin
                if (!in) begin
                    next_state = A;
                end else begin
                    next_state = B;
                end
            end
            B: begin
                if (!in) begin
                    next_state = C;
                end else begin
                    next_state = B;
                end
            end
            C: begin
                if (!in) begin
                    next_state = A;
                end else begin
                    next_state = D;
                end
            end
            D: begin
                if (!in) begin
                    next_state = C;
                end else begin
                    next_state = B;
                end
            end
            default: next_state = A;
        endcase
        current_state <= next_state; // Update the current state
    end
end

endmodule