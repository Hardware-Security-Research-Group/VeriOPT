module TopModule (
    input clk,  // Step 1: Declare the module TopModule with input port clk
    input in,   // Step 1: Declare the input port in
    output reg out // Step 1: Declare the output port out
);

// Step 2: Declare an internal signal xor_output
wire xor_output;

// Step 3: Implement the XOR gate
// XOR gate combines 'in' and 'out' to produce 'xor_output'
assign xor_output = in ^ out;

// Step 4: Implement the D flip-flop
// On the positive edge of 'clk', capture 'xor_output' into 'out'
always @(posedge clk) begin
    out <= xor_output; // Step 5: Assign the output of the D flip-flop to 'out'
end

endmodule