module TopModule (
    input [7:0] in,     // Step 2: Define the 8-bit input port
    output [31:0] out   // Step 2: Define the 32-bit output port
);

    // Step 3: Implement the sign extension logic
    // Replicate the sign bit (in[7]) 24 times and concatenate with the original input
    assign out = {{24{in[7]}}, in};

    // Step 4: The assignment above directly assigns the 32-bit sign-extended value to the output

endmodule