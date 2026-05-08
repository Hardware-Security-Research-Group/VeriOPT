// Step 1: Define the module and ports
module ring_counter4 (
    input clk,
    input rst,
    output [3:0] q
);

// Step 2: Implement the D flip-flops
reg [3:0] dff_q;

// Step 3: Implement the shift register logic
// On each rising clock edge, shift the contents of the shift register left by one bit
// Wrap the most significant bit (MSB) around to the least significant bit (LSB) to maintain the one-hot output pattern
always @(posedge clk or posedge rst) begin
    // Step 4: Implement the reset logic
    if (rst) begin
        // Initialize the output vector q to 4'b0001 on a synchronous reset (active high)
        dff_q <= 4'b0001;
    end else begin
        // Shift the contents of the shift register left by one bit
        dff_q <= {dff_q[2:0], dff_q[3]};
    end
end

// Step 5: Implement the output logic
// Assign the output vector q to the internal state of the ring counter
assign q = dff_q;

endmodule