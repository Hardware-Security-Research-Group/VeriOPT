module TopModule (
    input clk,
    input reset,
    input s,
    input w,
    output reg z
);

// Parameter declarations for FSM states
parameter A = 1'b0, B = 1'b1;

// Register declarations
reg state;               // Current state of the FSM
reg [1:0] w_count;       // Counter for the number of '1's in input w
reg [1:0] cycle_count;   // Counter for the number of cycles in state B

// State transition and output logic
always @(posedge clk) begin
    if (reset) begin
        // Step 5: Reset Logic
        // Initialize state and counters on reset
        state <= A;
        w_count <= 2'b00;
        cycle_count <= 2'b00;
        z <= 1'b0;
    end else begin
        case (state)
            A: begin
                // Step 3: State Transition Logic for State A
                if (s == 1'b1) begin
                    // Transition to state B
                    state <= B;
                    // Reset counters for the new sequence
                    cycle_count <= 2'b00;
                    w_count <= 2'b00;
                end
                // Stay in state A if s == 0
            end
            B: begin
                // Step 3: State Transition Logic for State B
                cycle_count <= cycle_count + 1'b1;
                if (w == 1'b1) begin
                    w_count <= w_count + 1'b1;
                end
                
                if (cycle_count == 2'b10) begin
                    // Step 4: Output Logic
                    if (w_count == 2'b10) begin
                        z <= 1'b1; // Set output z to 1 if there are exactly two '1's
                    end else begin
                        z <= 1'b0; // Otherwise, set output z to 0
                    end
                    // Reset counters for the next sequence
                    cycle_count <= 2'b00;
                    w_count <= 2'b00;
                end
            end
        endcase
    end
end

endmodule