module TopModule(
    input  clk,
    input  reset,
    input  s,
    input  w,
    output reg z
);

// Step 1: Define the states of the finite state machine
parameter A = 2'd0, B1 = 2'd1, B2 = 2'd2, B3 = 2'd3;

// Step 2: Determine the state transitions
reg [1:0] state;
reg [1:0] next_state;

// Step 3: Implement the logic for counting w = 1 in exactly two clock cycles
reg [1:0] count;
reg [1:0] next_count;

// Step 4: Set the output z based on the flag
reg flag;
reg next_flag;

// Step 5: Implement the reset logic
// The reset signal is active high synchronous
// Sequential logic is triggered on the positive edge of the clock
always @(posedge clk) begin
    if (reset) begin
        // Reset the FSM to state A
        state <= A;
        count <= 0;
        flag <= 0;
        z <= 0;
    end else begin
        // Step 2: Determine the state transitions
        state <= next_state;
        count <= next_count;
        flag <= next_flag;
        // Step 6: Set the output z based on the flag
        // This is done in the next state logic
    end
end

// Step 6: Define the next state and output logic
always @(*) begin
    // Step 2: Determine the state transitions
    next_state = state;
    next_count = count;
    next_flag = flag;
    
    case (state)
        A: begin
            // Transition to state B1 when s = 1
            if (s) begin
                // Step 3: Implement the logic for counting w = 1 in exactly two clock cycles
                next_state = B1;
                next_count = 0;
                next_flag = 0;
            end else begin
                // Stay in state A if s = 0
                // This is because the input 's' is only used to transition from state A to state B
                // Once in state B, the input 's' is ignored
                next_state = A;
            end
        end
        B1, B2, B3: begin
            // Ignore input s after transitioning from state A to B
            // Step 2: Determine the state transitions
            if (state == B1) begin
                // Check w and increment counter if w = 1
                if (w) begin
                    next_count = count + 1;
                end
                next_state = B2;
            end else if (state == B2) begin
                // Check w and increment counter if w = 1
                if (w) begin
                    next_count = count + 1;
                end
                next_state = B3;
            end else if (state == B3) begin
                // Check w and set flag if exactly two clock cycles have w = 1
                if (w) begin
                    next_count = count + 1;
                end
                // Step 4: Set the output z based on the flag
                if (count == 2) begin
                    next_flag = 1;
                    // Step 6: Set the output z based on the flag
                    // Fix: Only set z to 1 when count is exactly 2
                    z = 1;
                end else begin
                    next_flag = 0;
                    // Fix: Reset z to 0 when count is not equal to 2
                    z = 0;
                end
                // Transition from state B3 back to state B1
                // This is because the counter needs to be reset and the process needs to start again
                next_state = B1;
                next_count = 0;
                next_flag = 0;
            end
        end
    endcase
end

endmodule