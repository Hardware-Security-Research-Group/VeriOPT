// Step 1: Define the module interface
module TopModule(
    input clk, 
    input reset, 
    output reg [4:0] q
);

// Step 2: Initialize the LFSR
always @(posedge clk or posedge reset) begin
    // Step 2: Initialize the LFSR with a default value
    if (reset) begin
        q <= 5'b10000; // initialize q with 1 at the LSB when reset is active
    end else begin
        // Step 3: Define the tap positions
        // Identify the tap positions as 5 and 3 (note: the positions are 1-indexed, so we need to adjust them to 0-indexed positions: 4 and 2)
        // Step 4: Implement the LFSR
        // Use the XOR operation defined in Step 3 to update the LFSR state on the positive edge of the clock
        // Shift the LFSR state right by one bit, except for the tap positions which are updated using the XOR operation
        reg [4:0] next_q;
        next_q[4] = q[3] ^ q[0]; // tap position 5
        next_q[3] = q[2] ^ q[0]; // tap position 3
        next_q[2] = q[1];
        next_q[1] = q[0];
        next_q[0] = 1'b0; // shift the LSB to 0
        q <= next_q;
    end
end

endmodule