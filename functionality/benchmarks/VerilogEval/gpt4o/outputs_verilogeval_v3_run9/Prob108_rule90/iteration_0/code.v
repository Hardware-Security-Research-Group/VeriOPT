module TopModule (
    input clk,            // Clock signal
    input load,           // Load signal
    input [511:0] data,   // 512-bit input data
    output reg [511:0] q  // 512-bit output representing the state of the cells
);

    // Implementation Step 2: Define Registers
    // Register 'q' is already defined as an output reg to hold the current state.

    // Implementation Step 3: Main Functionality Block
    always @(posedge clk) begin
        if (load) begin
            // Implementation Step 3: Load Condition
            // Load the input data into the register q when load is high
            q <= data;
        end else begin
            // Implementation Step 4: Rule 90 Implementation
            // Compute the next state for each cell using Rule 90
            reg [511:0] next_state; // Temporary register to hold the next state

            // Handle boundary conditions and internal cells
            next_state[0] = q[1]; // q[0]'s next state is XOR of 0 and q[1]
            next_state[511] = q[510]; // q[511]'s next state is XOR of q[510] and 0

            // Loop through each cell from 1 to 510
            for (integer i = 1; i < 511; i = i + 1) begin
                next_state[i] = q[i-1] ^ q[i+1]; // XOR the neighbors for Rule 90
            end

            // Update register q with the computed next state
            q <= next_state;
        end
    end

    // Implementation Step 5: Output Assignment
    // The output 'q' is continuously assigned in the always block above

    // Implementation Step 6: End of Module
    // Module definition ends here

endmodule