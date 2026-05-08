// Step 1: Declare the module and ports
module TopModule(
    input [7:0] in,  // input port 'in' as an 8-bit signal
    output [7:0] out  // output port 'out' as an 8-bit signal
);

// Step 4: Implement the bit reversal logic
// Use a single assignment statement to assign each bit of the output 'out' to the corresponding bit of the input 'in', in reverse order.
// Fix: Assign the entire out vector at once to avoid multiple driver issue
// Fix: Use always @(*) block to ensure output is updated whenever input changes
always @(*) begin
    // Fix: Single assignment statement for the entire out vector
    out = {in[7], in[6], in[5], in[4], in[3], in[2], in[1], in[0]};  
end

endmodule