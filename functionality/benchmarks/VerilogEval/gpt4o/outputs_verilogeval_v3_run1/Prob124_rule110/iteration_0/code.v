module TopModule (
    input clk,              // Clock signal
    input load,             // Load signal (active high)
    input [511:0] data,     // Input data for loading the initial state
    output reg [511:0] q    // Output representing the current state of the cellular automaton
);

    // Step 2: Register Declaration
    reg [511:0] current_state; // Register to hold the current state of the cells
    reg [511:0] next_state;    // Register to hold the next state of the cells

    // Step 3: Rule 110 Logic
    always @(*) begin
        // Iterate over each cell from 0 to 511
        integer i;
        for (i = 0; i < 512; i = i + 1) begin
            // Handle boundary conditions by assuming q[-1] and q[512] are 0
            if (i == 0) begin
                // Leftmost cell, no left neighbor
                next_state[i] = (current_state[i] & current_state[i+1]) | (~current_state[i] & current_state[i+1]);
            end else if (i == 511) begin
                // Rightmost cell, no right neighbor
                next_state[i] = (current_state[i-1] & ~current_state[i]) | (~current_state[i-1] & current_state[i]);
            end else begin
                // Intermediate cells
                next_state[i] = (current_state[i-1] & ~current_state[i]) | (current_state[i] & current_state[i+1]) | (~current_state[i-1] & current_state[i+1]);
            end
        end
    end

    // Step 4: Load Logic and Step 5: State Update Logic
    always @(posedge clk) begin
        if (load) begin
            // Load new data into current state when load is high
            current_state <= data;
        end else begin
            // Otherwise, update current state with next state
            current_state <= next_state;
        end
    end

    // Step 6: Output Assignment
    always @(posedge clk) begin
        // Assign current state to output q
        q <= current_state;
    end

endmodule