module TopModule (
    input [2:0] in,   // Step 1: Declare the input port 'in' as a 3-bit vector
    output reg [1:0] out // Step 1: Declare the output port 'out' as a 2-bit vector
);

// Step 2: Population Count Logic
// Step 3: Combinational Logic Implementation
always @(*) begin
    // Initialize the output 'out' to 0
    out = 0;
    // Check each bit of the input 'in' and increment the count if it's '1'
    out = in[0] + in[1] + in[2];
end

// Step 4: Output Connection
// The output 'out' is connected to the result of the population count logic

endmodule