module TopModule (
    input clk,
    input reset,
    input s,
    input w,
    output reg z
);

// State definitions
parameter A = 2'b00,  // Initial state
          B = 2'b01,  // Transition state
          C = 2'b10;  // Counting state for evaluating 'w'

// Registers for state, counting occurrences, and cycle tracking
reg [1:0] state;         // Register to hold the current state
reg [1:0] counter;       // Register to count occurrences of w = 1
reg [1:0] cycle_count;   // Register to count clock cycles (up to 3)

// Synchronous logic
always @(posedge clk) begin
    if (reset) begin
        // Reset logic: Initialize state and clear counters
        state <= A;
        counter <= 2'b00;
        cycle_count <= 2'b00;
        z <= 1'b0;
    end else begin
        case (state)
            // State A Logic: Check for s = 1 to transition to state B
            A: begin
                if (s == 1) begin
                    // Transition to state B
                    state <= B;
                    counter <= 2'b00;      // Reset counter
                    cycle_count <= 2'b00;  // Reset cycle_count
                end
            end
            
            // State B Logic: Prepare for counting 'w' input
            B: begin
                // Move to counting state
                state <= C;
            end

            // State C Logic: Count w occurrences over 3 cycles
            C: begin
                if (cycle_count < 2'b11) begin
                    // Increment cycle_count for three cycles
                    cycle_count <= cycle_count + 1'b1;
                    if (w == 1) begin
                        // Increment counter if w is 1
                        counter <= counter + 1'b1;
                    end
                end else begin
                    // Evaluate counter after 3 cycles
                    if (counter == 2'b10) begin
                        // Set z to 1 if there are exactly two 1's
                        z <= 1'b1;
                    end else begin
                        // Set z to 0 otherwise
                        z <= 1'b0;
                    end
                    // Reset counter and cycle_count for next evaluation
                    counter <= 2'b00;
                    cycle_count <= 2'b00;
                    // Return to state B for next evaluation
                    state <= B;
                end
            end

            // Default case to handle any unexpected state
            default: state <= A;
        endcase
    end
end

endmodule