// Step 1: Declare the module and its ports
module ring_counter4 (
    input clk,
    input rst,
    output reg [3:0] q // Declare q as a reg here to avoid naming conflict
);

// Step 2: Initialize the output vector q
// Removed the reg declaration for q here to avoid naming conflict
initial q = 4'b0001; // Initialize q to 4'b0001

// Step 3: Design the D flip-flops
reg [3:0] d; // Declare d as a reg to store the data input for each flip-flop

// Step 4: Implement the shift register
always @(posedge clk or posedge rst) begin
    // Step 4.1: If reset is high, reset the output vector q
    if (rst) begin
        q <= 4'b0001; // Reset q to 4'b0001
    end
    // Step 4.2: If reset is low, shift the output vector q left
    else begin
        // Step 4.2.1: Calculate the new data input for each flip-flop
        d[0] = q[3]; // MSB is connected to LSB
        d[1] = q[0];
        d[2] = q[1];
        d[3] = q[2];
        // Step 4.2.2: Update the output vector q
        q <= d; // Update q with the new data input
    end
end

// No need for additional code, the always block takes care of the state sequence
endmodule