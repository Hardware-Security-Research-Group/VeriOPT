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
reg check_complete;      // Flag to indicate completion of 3-cycle check

// State transition and output logic
always @(posedge clk) begin
    if (reset) begin
        // Reset Logic Fix
        // Initialize state and counters on reset
        state <= A;
        w_count <= 2'b00;
        cycle_count <= 2'b00;
        z <= 1'b0;
        check_complete <= 1'b0;
    end else begin
        case (state)
            A: begin
                // State Transition Logic for State A
                if (s == 1'b1) begin
                    // Transition to state B
                    state <= B;
                    // Reset counters for the new sequence
                    cycle_count <= 2'b00;
                    w_count <= 2'b00;
                    check_complete <= 1'b0;
                end
                // Stay in state A if s == 0
            end
            B: begin
                // State Transition Logic for State B
                if (!check_complete) begin
                    cycle_count <= cycle_count + 1'b1;
                    if (w == 1'b1) begin
                        w_count <= w_count + 1'b1;
                    end
                    
                    if (cycle_count == 2'b10) begin
                        // Output Logic Fix
                        if (w_count == 2'b10) begin
                            z <= 1'b1; // Set output z to 1 if there are exactly two '1's
                        end else begin
                            z <= 1'b0; // Otherwise, set output z to 0
                        end
                        check_complete <= 1'b1;  // Mark as check complete
                    end
                end else begin
                    // Reset for the next 3-clock cycle check
                    cycle_count <= 2'b00;
                    w_count <= 2'b00;
                    check_complete <= 1'b0;
                    z <= 1'b0;  // Reset output z after one cycle
                end
            end
        endcase
    end
end

endmodule