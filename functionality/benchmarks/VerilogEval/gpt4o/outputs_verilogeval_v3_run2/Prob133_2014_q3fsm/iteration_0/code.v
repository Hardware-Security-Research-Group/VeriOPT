module TopModule (
    input clk,
    input reset,
    input s,
    input w,
    output reg z
);

// Step 2: Define the state parameters
parameter A = 2'b00,  // Initial state
          B = 2'b01,  // Transition state
          C = 2'b10;  // Counting state for evaluating 'w'

// Step 3: Declare the necessary registers
reg [1:0] state;          // Register to hold the current state
reg [1:0] counter;        // Register to count occurrences of w = 1
reg [1:0] cycle_count;    // Register to count clock cycles (up to 3)

// Step 4: Implement the initial/reset logic
always @(posedge clk) begin
    if (reset) begin
        state <= A;        // Initialize state to A
        counter <= 2'b00;  // Clear counter
        cycle_count <= 2'b00;  // Clear cycle_count
        z <= 1'b0;         // Initialize output z to 0
    end else begin
        case (state)
            // Step 5a: State A logic
            A: begin
                if (s == 1) begin
                    state <= B;    // Transition to state B
                    counter <= 2'b00;  // Reset counter
                    cycle_count <= 2'b00;  // Reset cycle_count
                end
            end
            
            // Step 5b: State B logic
            B: begin
                if (cycle_count < 2'b11) begin
                    cycle_count <= cycle_count + 1'b1;  // Increment cycle_count
                    if (w == 1) begin
                        counter <= counter + 1'b1;  // Increment counter if w is 1
                    end
                end else begin
                    // Step 6: Evaluate counter after 3 cycles
                    if (counter == 2'b10) begin
                        z <= 1'b1;   // Set z to 1 if there are exactly two 1's
                    end else begin
                        z <= 1'b0;   // Set z to 0 otherwise
                    end
                    // Reset counter and cycle_count for next evaluation
                    counter <= 2'b00;
                    cycle_count <= 2'b00;
                end
            end

            default: state <= A;  // Default case to handle any unexpected state
        endcase
    end
end

endmodule