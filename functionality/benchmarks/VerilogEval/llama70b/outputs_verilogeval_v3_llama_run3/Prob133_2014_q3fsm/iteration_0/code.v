// Step 1: Define the states of the FSM
// Define the states as parameters
parameter STATE_A = 2'b00;
parameter STATE_B = 2'b01;

// Step 2: Determine the state transitions
// Step 3: Implement the logic for State B
// Step 4: Implement the reset logic
// Step 5: Declare the module and its ports
module TopModule(
    // Input ports
    input clk,
    input reset,
    input s,
    input w,
    // Output port
    output reg z
);

// Step 6: Implement the FSM using Verilog code
reg [1:0] state; // Register to hold the current state
reg [1:0] count; // Register to count the number of w = 1
reg [2:0] cycle; // Register to count the number of cycles in State B
reg prev_w; // Register to hold the previous value of w

// Initialize the state, count, cycle, and prev_w registers
initial begin
    state = STATE_A;
    count = 0;
    cycle = 0;
    prev_w = 0;
end

// Step 1: Define the states of the FSM (already done above)

// Step 6: Implement the FSM using Verilog code
always @(posedge clk or posedge reset) begin
    // Step 4: Implement the reset logic
    if (reset) begin
        // Reset the state, count, cycle, and prev_w registers
        state <= STATE_A;
        count <= 0;
        cycle <= 0;
        prev_w <= 0;
        z <= 0; // Step 4: Reset z output after reset
    end else begin
        // Step 2: Determine the state transitions
        case (state)
            STATE_A: begin
                // If s = 1, transition to State B
                if (s) begin
                    // Step 2: Transition from State A to State B
                    state <= STATE_B;
                    count <= 0;
                    cycle <= 0;
                    prev_w <= w;
                end
                // Step 5: Ignore s input in State A
                else begin
                    // Step 5: Stay in State A if s = 0
                    state <= STATE_A;
                end
            end
            STATE_B: begin
                // Check for reset
                if (reset) begin
                    // Step 4: Implement the reset logic
                    state <= STATE_A;
                    count <= 0;
                    cycle <= 0;
                    prev_w <= 0;
                    z <= 0; // Step 4: Reset z output after reset
                end else begin
                    // Count the number of w = 1 in the next three clock cycles
                    if (cycle < 3) begin
                        // Step 3: Implement the logic for State B
                        if (w) begin
                            // Step 3: Count w = 1
                            count <= count + 1;
                        end
                        // Step 3: Increment cycle counter
                        cycle <= cycle + 1;
                        // Step 3: Update prev_w register
                        prev_w <= w;
                    end else begin
                        // If the count is exactly 2, set z = 1
                        if (count == 2) begin
                            // Step 3: Implement the logic for State B
                            z <= 1;
                        end else begin
                            // Step 3: Implement the logic for State B
                            z <= 0;
                        end
                        // Reset the count and cycle registers
                        count <= 0;
                        cycle <= 0;
                        // Step 2: Transition back to State A
                        state <= STATE_A;
                    end
                end
            end
            default: begin
                // Do nothing
            end
        endcase
    end
end

endmodule