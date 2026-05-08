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
    if (in == 4'b0000) begin
        pos = 2'b00; // Fix: No change needed here
    end else if (in[3] == 1'b1) begin
        // Most significant bit is high, output position 3
        pos = 2'b11;
    end else if (in[2] == 1'b1) begin
        // Second most significant bit is high, output position 2
        pos = 2'b10;
    end else if (in[1] == 1'b1) begin
        // Third most significant bit is high, output position 1
        pos = 2'b01;
    end else begin
        // Least significant bit is high, output position 0
        pos = 2'b00;
    end
end

// Step 5: Assign the output value to the pos port
// Already done in the always block above

endmodule