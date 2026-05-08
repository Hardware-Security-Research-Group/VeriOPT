module TopModule(
    input clk,
    input reset,
    input in,
    output reg out
);

// Step 1: Define state parameters
parameter STATE_B = 1'b0;  // State B with output 1
parameter STATE_A = 1'b1;  // State A with output 0

// Step 2: Declare a register for the current state
reg state;

// Step 3: State register initialization and state transition logic
always @(posedge clk) begin
    if (reset) begin
        // Initialize the state to STATE_B on reset
        state <= STATE_B;
    end else begin
        // State transition logic
        case (state)
            STATE_B: begin
                if (in == 1'b0)
                    state <= STATE_A;
                // Remain in STATE_B if in == 1'b1
            end
            STATE_A: begin
                if (in == 1'b0)
                    state <= STATE_B;
                // Remain in STATE_A if in == 1'b1
            end
        endcase
    end
end

// Step 4: Output logic
always @(state) begin
    case (state)
        STATE_B: out = 1'b1;  // Output 1 in state B
        STATE_A: out = 1'b0;  // Output 0 in state A
    endcase
end

endmodule