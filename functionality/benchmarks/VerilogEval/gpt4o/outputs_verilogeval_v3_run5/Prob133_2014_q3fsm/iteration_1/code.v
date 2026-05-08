module TopModule (
    input clk,
    input reset,
    input s,
    input w,
    output reg z
);

// Parameters for FSM states
parameter A = 1'b0;
parameter B = 1'b1;

// Registers to hold the current state, w count, and cycle count
reg state;
reg [1:0] w_count;      // To count the number of times 'w' is 1
reg [1:0] cycle_count;  // To keep track of cycles in state B

// Initial block to set initial values
initial begin
    state = A;
    w_count = 2'b00;
    cycle_count = 2'b00;
    z = 1'b0;
end

// Sequential logic for state transition and output generation
always @(posedge clk) begin
    if (reset) begin
        // Reset logic: Return to state A and reset counters and output
        state <= A;
        w_count <= 2'b00;
        cycle_count <= 2'b00;
        z <= 1'b0;
    end else begin
        case (state)
            A: begin
                // State A logic
                if (s == 1'b1) begin
                    // Transition to state B if s is 1
                    state <= B;
                    w_count <= 2'b00;
                    cycle_count <= 2'b00;
                end
            end
            B: begin
                // State B logic
                cycle_count <= cycle_count + 1'b1; // Increment cycle count
                if (w == 1'b1) begin
                    w_count <= w_count + 1'b1; // Increment w count if w is 1
                end
                
                if (cycle_count == 2'b10) begin
                    // Fix: Check if cycle_count reached 2 (third clock cycle)
                    if (w_count == 2'b10) begin
                        // Fix: Set z to 1 if w_count is exactly 2
                        z <= 1'b1;
                    end else begin
                        z <= 1'b0; // Set z to 0 otherwise
                    end
                    // Fix: Reset counters for the next three cycles
                    w_count <= 2'b00;
                    cycle_count <= 2'b00;
                end else begin
                    z <= 1'b0; // Ensure z is reset after the evaluation
                end
            end
        endcase
    end
end

endmodule