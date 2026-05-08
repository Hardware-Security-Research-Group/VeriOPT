// Step 1: Declare the module
module TopModule(
    input [99:0] in,  // Step 1a: Declare the input port in as a 100-bit vector
    output reg [99:0] out  // Step 1b: Declare the output port out as a 100-bit vector and as a reg
    // Fix: Changed 'wire' to 'reg' to allow assignment to out
);

// Step 2: Reverse the bit ordering
// Step 2a: Use a for loop to iterate over the bits of the input in
// Step 2b: Assign each bit of the output out to the corresponding bit of the input in, but in reverse order
// Fix: Changed sensitivity list from @(*) to @(in) to fix warning about empty sensitivity list
always @(in) begin
    for (int i = 0; i < 100; i++) begin
        // Step 2b: Assign each bit of the output out to the corresponding bit of the input in, but in reverse order
        out[i] = in[99 - i];
    end
end

// Step 3: Assign the output (Implicitly done in Step 2)

endmodule