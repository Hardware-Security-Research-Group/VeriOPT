module TopModule(
    input  wire clk,
    input  wire reset,
    input  wire in,
    output reg  out
);

// Step 2: State Encoding
localparam state_A = 1'b0;
localparam state_B = 1'b1;

// Step 3: State Register
reg current_state, next_state;

// Step 4: State Transition Logic
always @(posedge clk) begin
    if (reset) begin
        // Reset to state B
        current_state <= state_B;
    end else begin
        // Update current state to next state
        current_state <= next_state;
    end
end

// Step 5: Next State Logic
always @(*) begin
    case (current_state)
        state_B: begin
            if (in == 0)
                next_state = state_A;  // B --in=0--> A
            else
                next_state = state_B;  // B --in=1--> B
        end
        state_A: begin
            if (in == 0)
                next_state = state_B;  // A --in=0--> B
            else
                next_state = state_A;  // A --in=1--> A
        end
        default: begin
            next_state = state_B; // Default to state B
        end
    endcase
end

// Step 6: Output Logic
always @(*) begin
    case (current_state)
        state_B: out = 1;  // Output is 1 in state B
        state_A: out = 0;  // Output is 0 in state A
        default: out = 1;  // Default output to match state B
    endcase
end

endmodule