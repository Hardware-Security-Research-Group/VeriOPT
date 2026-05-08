// Step 1: Declare the module TopModule with input and output ports
// Fix: Changed output port pos from wire to reg
module TopModule(
    input [3:0] in, 
    output reg [1:0] pos // Fix: Changed pos from wire to reg
);

// Step 2: Determine the output for each possible input combination
// This is handled by the combinational logic below

// Step 3: Implement the priority encoder logic
// Check each input bit from most significant to least significant
// When the first 1 bit is found, output its position
always @(*) begin
    // Step 4: Handle the case where none of the input bits are high
    // If none of the input bits are high, output zero
    // Fix: Corrected the logic to handle multiple bits being 1
    if (in == 4'b0000) begin
        pos = 2'b00; // Fix: No change needed here
    end else if (in[3] == 1'b1) begin
        // Most significant bit is 1, output 3
        // Fix: Changed the output value to 2'b11
        pos = 2'b11; 
    end else if (in[2] == 1'b1) begin
        // Second most significant bit is 1, output 2
        // Fix: Changed the output value to 2'b10
        pos = 2'b10; 
    end else if (in[1] == 1'b1) begin
        // Third most significant bit is 1, output 1
        // Fix: Changed the output value to 2'b01
        pos = 2'b01; 
    end else if (in[0] == 1'b1) begin
        // Least significant bit is 1, output 0
        // Fix: Changed the output value to 2'b00
        pos = 2'b00; 
    end else begin
        // No bits are 1, output 0
        // Fix: No change needed here
        pos = 2'b00; 
    end
end

// Step 5: Assign the output value to the pos port
// Already done in the always block above

endmodule