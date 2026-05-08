// Step 1: Declare the TopModule with the specified interface
// Implementing the module with input clk, d, and output q
module TopModule(
    input  clk,  // Clock signal
    input  d,    // Data input
    input  rst_n, // Active low reset
    output reg q  // Output
);

// Step 2: Implement a single flip-flop to capture the input data on both the rising and falling edges of the clock
reg q_capture = 0;  // Initialize q_capture to 0, Step 2a: Initialize the flip-flop
// Step 3: Update q_capture and q on both the rising and falling edges of the clock
always @(posedge clk or negedge clk or negedge rst_n) begin
    // Step 3a: Reset q_capture and q on the negative edge of the reset signal
    if (!rst_n) begin
        q_capture <= 0; // Reset q_capture, Step 3b: Reset logic
        q <= 0; // Reset q, Step 3c: Reset logic
    end else if (clk) begin
        // Step 3d: Update q_capture and q on the positive edge of the clock
        q_capture <= d; // Update q_capture, Step 3e: Update logic
        q <= d; // Update q, Step 3f: Update logic
    end else begin
        // Step 3g: Update q_capture and q on the negative edge of the clock
        q_capture <= d; // Update q_capture, Step 3h: Update logic
        q <= d; // Update q, Step 3i: Update logic
    end
end

endmodule