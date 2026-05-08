module TopModule (
    input clk,              // Clock signal
    input load,             // Load signal (active high)
    input [511:0] data,     // Input data for loading the initial state
    output reg [511:0] q    // Output representing the current state of the cellular automaton
);

    // Registers to hold the current and next states
    reg [511:0] current_state; // Register to hold the current state of the cells
    reg [511:0] next_state;    // Register to hold the next state of the cells

    // Logic to calculate the next state based on Rule 110
    always @(*) begin
        integer i;
        for (i = 0; i < 512; i = i + 1) begin
            if (i == 0) begin
                // Fix: Correctly handle the boundary condition for the first cell (left neighbor assumed as 0)
                next_state[i] = (current_state[i+1] & ~current_state[i]) |
                                (~current_state[i] & current_state[i+1]);
            end else if (i == 511) begin
                // Fix: Correctly handle the boundary condition for the last cell (right neighbor assumed as 0)
                next_state[i] = (current_state[i-1] & ~current_state[i]) |
                                (~current_state[i-1] & current_state[i]);
            end else begin
                // Fix: Logic for intermediate cells according to Rule 110
                next_state[i] = (current_state[i-1] & ~current_state[i]) |
                                (current_state[i] & current_state[i+1]) |
                                (~current_state[i-1] & current_state[i+1]);
            end
        end
    end

    // Sequential logic for loading data and updating the current state
    always @(posedge clk) begin
        if (load) begin
            // Fix: Ensure proper loading of data into current state when load is high
            current_state <= data;
        end else begin
            // Fix: Update current state with calculated next state
            current_state <= next_state;
        end
    end

    // Output assignment
    always @(posedge clk) begin
        // Fix: Assign the current state to the output q
        q <= current_state;
    end

endmodule