// Step 1: Define the module interface
module TopModule (
    input clk, 
    input L, 
    input q_in, 
    input r_in, 
    output reg Q
);

// Step 2: Determine the functionality of the module (no code required)

// Step 3: Implement the loading functionality
// Step 4: Implement the update functionality
// Step 5: Implement the clocking
// Step 6: Combine the implementation steps
always @(posedge clk) begin
    // Step 3: Implement the loading functionality when L is asserted
    if (L) begin
        // Load the value of r_in into Q
        Q <= r_in;
    end else begin
        // Step 4: Implement the update functionality when L is deasserted
        // Update Q based on the current value of Q and the input q_in
        Q <= q_in;
    end
end

endmodule