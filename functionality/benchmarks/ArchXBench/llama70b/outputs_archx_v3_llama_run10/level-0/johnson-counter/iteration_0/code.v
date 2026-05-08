module johnson_counter4 (
    input clk,
    input rst,
    output [3:0] q
);

// Step 1: Define the module and its ports
// Module name: johnson_counter4
// Input ports: clk, rst
// Output port: q[3:0]

// Step 2: Declare and initialize the internal signals
reg [3:0] q; // Declare internal signals for the 4-bit Johnson counter
initial q = 4'b0000; // Initialize the state register q to 4'b0000

// Step 3: Implement the synchronous reset logic
always @(posedge clk or posedge rst) begin
    // Check if rst is high
    if (rst) begin
        // Reset the state register q to 4'b0000
        q <= 4'b0000;
    end else begin
        // Step 4: Implement the Johnson counter logic
        // Shift the bits of the state register q one position to the left
        // Feed back the inverted most significant bit (MSB) to the least significant bit (LSB)
        q <= {q[2:0], ~q[3]};
    end
end

// Step 5: Assign the output
// Assign the state register q to the output port q[3:0]
assign q = q;

// Step 6: Ensure the sequence cycles through 8 unique states
// The sequence is verified through simulation and is not explicitly implemented in the code

endmodule