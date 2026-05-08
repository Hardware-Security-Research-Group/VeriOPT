// Step 1: Declare the TopModule with the specified interface
// Implementing the module with input clk, d, and output q
module TopModule(
    input  clk,  // Clock signal
    input  d,    // Data input
    input  rst_n, // Active low reset
    output reg q  // Output
);

// Step 2: Implement the edge detection logic for both rising and falling edges of the clock
// We will use two D-type flip-flops to capture the input data on both edges of the clock
reg q_rising_edge = 0;  // Initialize q_rising_edge to 0, Step 2a: Initialize the flip-flops
reg q_falling_edge = 0;  // Initialize q_falling_edge to 0, Step 2b: Initialize the flip-flops

// Step 3: Implement the positive edge triggered flip-flop
// On the positive edge of the clock, update q_rising_edge with the input data
always @(posedge clk or negedge rst_n) begin
    // Step 3a: Reset q_rising_edge on the negative edge of the reset signal
    if (!rst_n) begin
        q_rising_edge <= 0; // Reset q_rising_edge, Step 3b: Reset logic
    end else begin
        // Step 3c: Update q_rising_edge on the positive edge of the clock
        q_rising_edge <= d; // Update q_rising_edge, Step 3d: Update logic
    end
end

// Step 4: Implement the negative edge triggered flip-flop using the inverted clock signal
// On what would be the negative edge of the original clock, update q_falling_edge with the input data
always @(negedge clk or negedge rst_n) begin
    // Step 4a: Reset q_falling_edge on the negative edge of the reset signal
    if (!rst_n) begin
        q_falling_edge <= 0; // Reset q_falling_edge, Step 4b: Reset logic
    end else begin
        // Step 4c: Update q_falling_edge on the negative edge of the clock
        q_falling_edge <= d; // Update q_falling_edge, Step 4d: Update logic
    end
end

// Step 5: Combine the outputs from both flip-flops to generate the final output q
// Since both flip-flops update on different edges, we need to select the output based on the current state of the clock
always @(posedge clk or negedge clk or negedge rst_n) begin
    // Step 5a: Reset q on the negative edge of the reset signal
    if (!rst_n) begin
        q <= 0; // Reset q, Step 5b: Reset logic
    end else if (clk) begin
        // Step 5c: If the clock is high, use the output from the positive edge triggered flip-flop
        q <= q_rising_edge; // Update q, Step 5d: Update logic
    end else begin
        // Step 5e: If the clock is low, use the output from the negative edge triggered flip-flop
        q <= q_falling_edge; // Update q, Step 5f: Update logic
    end
end

endmodule