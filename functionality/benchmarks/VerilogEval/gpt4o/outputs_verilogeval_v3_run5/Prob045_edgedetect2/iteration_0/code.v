module TopModule (
    input clk,           // Input clock signal
    input [7:0] in,      // 8-bit input vector
    output reg [7:0] anyedge // 8-bit output vector for edge detection
);

// Step 2: Register for Previous Input
reg [7:0] prev_in; // Register to store previous input values

// Step 3: Edge Detection Logic
always @(posedge clk) begin
    // Detect edges by XORing current input with previous input
    // If a bit changes state (0->1 or 1->0), the corresponding bit in anyedge will be set to 1
    anyedge <= in ^ prev_in;
    
    // Update the previous input register with the current input
    prev_in <= in;
end

endmodule