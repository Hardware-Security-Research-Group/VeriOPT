module binary_encoder_8to3 (
    input  [7:0] in,
    output [2:0] out
);

// Step 1: Define the module and its ports
// The module binary_encoder_8to3 is defined with input port in[7:0] and output port out[2:0]

// Step 2: Determine the logic for the binary encoder
// We will use a combination of logical operations to generate the 3-bit binary output
wire [2:0] temp_out;

// Step 3: Handle the case where no input is high or more than one input is high
// We need to drive the output to 0 when the input vector has no bits set or more than one bit set
wire is_one_hot;
assign is_one_hot = (in[0] + in[1] + in[2] + in[3] + in[4] + in[5] + in[6] + in[7]) == 1;

// Step 4: Propagate X or Z values through the output
// We need to ensure that any X or Z value on any input bit propagates through to the corresponding output bits
// We will use a combination of logical operations to achieve this
assign temp_out[0] = (in[1] | in[3] | in[5] | in[7]) & is_one_hot;
assign temp_out[1] = (in[2] | in[3] | in[6] | in[7]) & is_one_hot;
assign temp_out[2] = (in[4] | in[5] | in[6] | in[7]) & is_one_hot;

// Step 5: Implement the combinational logic
// We will use a combination of logical operations to implement the binary encoder logic
// We will use the input bits to generate the 3-bit binary output
// The above assign statements implement the combinational logic

// Step 6: Assign the output values
// We will assign the output values based on the binary index of the highest active input
assign out = (~is_one_hot) ? 3'b0 : temp_out;

endmodule