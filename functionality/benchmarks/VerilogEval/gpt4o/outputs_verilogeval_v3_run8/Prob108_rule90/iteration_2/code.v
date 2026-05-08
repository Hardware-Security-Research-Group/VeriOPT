module TopModule (
    input clk,
    input load,
    input [511:0] data,
    output reg [511:0] q
);

    // Step 1: Declare Registers for Current and Next State
    reg [511:0] current_state;
    reg [511:0] next_state;

    // Step 2: State Initialization and Update Logic
    always @(posedge clk) begin
        // Step 2a: Check if load is asserted
        if (load) begin
            // Step 2b: Load the input data into the current state
            current_state <= data;
        end else begin
            // Step 3: Calculate the next state based on Rule 90
            integer i;
            reg left;  // Fix: Declare as reg for procedural logic
            reg right; // Fix: Declare as reg for procedural logic
            for (i = 0; i < 512; i = i + 1) begin
                // Step 3a: Define left and right neighbors
                // Fix: Use reg for left and right, and handle boundaries correctly
                left = (i == 0) ? 1'b0 : current_state[i-1];
                right = (i == 511) ? 1'b0 : current_state[i+1];
                
                // Step 3b: Calculate the next state for each cell using XOR
                next_state[i] = left ^ right;
            end
            
            // Step 4: Update the current state with the next state
            current_state <= next_state;
        end
    end

    // Step 5: Output Assignment
    // Continuously assign the current state to the output q
    always @(posedge clk) begin
        q <= current_state;
    end

endmodule