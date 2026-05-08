// Define the module TopModule
module TopModule(
    input [7:0] in,  // 8-bit input
    output [31:0] out // 32-bit output
);

    // The module interface is defined above
    // Identify the sign bit of the input, which is the most significant bit (MSB) of the input, in[7]
    
    // To replicate the sign bit, we can use a different approach
    // We will use a reg to store the replicated sign bits
    reg [23:0] sign_bits; // Declare a reg to store the replicated sign bits
    
    // Fix: Use an always block to set the value of sign_bits based on the sign bit of the input
    always @(*) begin
        if (in[7] == 1'b1) begin
            // If the sign bit is 1, set sign_bits to all ones
            sign_bits = 24'hffffffff; 
        end else begin
            // If the sign bit is 0, set sign_bits to all zeros
            sign_bits = 24'h0; 
        end
    end

    // Assign the out signal the value of the concatenated sign_bits and in
    assign out = {sign_bits, in}; // Concatenate sign_bits and in to form the 32-bit output

endmodule