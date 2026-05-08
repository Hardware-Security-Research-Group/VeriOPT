// Step 1: Declare the module and its ports
module TopModule(
    input [3:0] in, // 4-bit input port
    output reg [1:0] pos // 2-bit output port, Fix: Changed to reg to allow assignment
);

// Step 2 & 3: Implement the priority encoder logic
// Check each input bit from most significant to least significant, and output the position of the first 1 bit found
// Fix: Corrected the output values for each input combination
always @(*) begin
    // Step 4: Handle the case where no input bits are high
    // Fix: Set pos to 2'b00 when in is 4'b0000
    if (in == 4'b0000) begin
        // If all input bits are zero, output zero
        pos = 2'b00; // Fix: Corrected output value
    end else if (in[3] == 1'b1) begin
        // If the most significant bit is 1, output 3
        // Fix: Corrected output value
        pos = 2'b11;
    end else if (in[2] == 1'b1) begin
        // If the second most significant bit is 1, output 2
        // Fix: Corrected output value
        pos = 2'b10;
    end else if (in[1] == 1'b1) begin
        // If the third most significant bit is 1, output 1
        // Fix: Corrected output value
        pos = 2'b01;
    end else begin
        // If the least significant bit is 1, output 0
        // Fix: Corrected output value
        pos = 2'b00;
    end
end

endmodule