module TopModule (
    input clk,               // Step 1: Clock signal
    input [7:0] in,          // Step 1: 8-bit input vector
    output reg [7:0] anyedge // Step 1: 8-bit output vector for edge detection
);

// Step 2: Register declaration to store previous state of input
reg [7:0] in_d;

// Step 3: Edge detection logic
always @(posedge clk) begin
    // Detect edges by comparing current input with previous input
    anyedge <= in ^ in_d; // XOR operation detects any change (edge)
    
    // Update previous input state
    in_d <= in; 
end

// Step 4: Output `anyedge` is already assigned in the always block above

endmodule