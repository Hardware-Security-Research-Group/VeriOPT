// Step 1: Declare the module and its ports
module TopModule(
    input  clk,  // clock signal
    input  in,   // one-bit input
    output out    // one-bit output
);

// Step 2: Define the internal signals and components
reg out_reg;  // internal signal to hold the output of the D flip-flop

// Step 3: Implement the XOR gate
// Create an instance of a two-input XOR gate with inputs 'in' and 'out_reg'
wire xor_out;  // internal signal to hold the output of the XOR gate
assign xor_out = in ^ out_reg;  // XOR operation

// Step 4: Implement the D flip-flop
// Create an instance of a D flip-flop with input 'xor_out', clock 'clk', and output 'out_reg'
always @(posedge clk) begin
    // Since there is no reset, the D flip-flop will not have a reset input
    out_reg <= xor_out;  // assign the output of the XOR gate to the D flip-flop
end

// Step 5: Connect the output of the D flip-flop to the output port
assign out = out_reg;  // assign the output of the D flip-flop to the output port

endmodule