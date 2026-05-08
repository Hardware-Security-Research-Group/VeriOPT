module TopModule(
    input [7:0] in,       // Step 1: Declare the module with input port (8 bits)
    output [31:0] out     // Step 1: Declare the output port (32 bits)
);

// Step 2: Identify the sign bit
wire sign_bit = in[7];

// Step 3: Use the replication operator to replicate the sign bit 24 times
wire [23:0] replicated_sign = {24{sign_bit}};

// Step 4: Concatenate the replicated sign bit with the original 8-bit input
assign out = {replicated_sign, in}; // Step 5: Assign to the output

endmodule