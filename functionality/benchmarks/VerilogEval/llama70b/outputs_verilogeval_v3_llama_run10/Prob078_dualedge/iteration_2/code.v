// Step 1: Declare the TopModule with the specified interface
// Implementing the module with input clk, d, and output q
module TopModule(
    input  clk,  // Clock signal
    input  d,    // Data input
    input  rst_n, // Active low reset
    output reg q  // Output
);

// Step 2: Implement a single flip-flop to capture the input data on both the rising and falling edges of the clock
reg q_int = 0;  // Initialize q_int to 0, Step 2a: Initialize the flip-flop
// Step 3: Update q_int on both the rising and falling edges of the clock
always @(posedge clk or negedge clk or negedge rst_n) begin
    // Step 3a: Reset q_int on the negative edge of the reset signal
    if (!rst_n) begin
        q_int <= 0; // Reset q_int, Step 3b: Reset logic
    end else if (clk) begin
        // Step 3c: Update q_int on the positive edge of the clock
        q_int <= d; // Update q_int, Step 3d: Update logic
    end else begin
        // Step 3e: Update q_int on the negative edge of the clock
        q_int <= d; // Update q_int, Step 3f: Update logic
    end
end

// Step 4: Assign the output q to the value of q_int on both the rising and falling edges of the clock
always @(posedge clk or negedge clk) begin
    // Step 4a: Assign q to q_int on both the rising and falling edges of the clock
    q <= q_int; // Assign q, Step 4b: Assignment logic
end

endmodule