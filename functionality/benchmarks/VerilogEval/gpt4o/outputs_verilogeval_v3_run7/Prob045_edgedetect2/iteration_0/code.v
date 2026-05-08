`timescale 1ns/1ns

// Step 1: Module Declaration
module TopModule(
    input clk,           // Clock input
    input [7:0] in,      // 8-bit input vector
    output reg [7:0] anyedge // 8-bit output vector for edge detection
);

// Step 2: Register Declaration
reg [7:0] prev_state; // Register to store the previous state of the input vector

// Step 3: Edge Detection Logic
always @(posedge clk) begin
    // Sub-step 3a, 3b, 3c: Compare each bit of the current 'in' with 'prev_state'
    // and set 'anyedge' accordingly
    anyedge <= in ^ prev_state;
    
    // Step 4: Update Previous State
    prev_state <= in;
end

endmodule