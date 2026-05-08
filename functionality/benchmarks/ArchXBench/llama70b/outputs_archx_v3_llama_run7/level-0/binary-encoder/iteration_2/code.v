// Step 1: Define the module and ports
module binary_encoder_8to3 (
    input  [7:0] in,
    output [2:0] out
);

// Step 2: Determine the encoding logic
// We will use a simple priority encoder to determine the binary index of the highest active input
// We will use a combinational logic approach to implement the encoder

// Step 3: Handle invalid input cases
// When the input vector has no bits set, the encoder should drive its outputs to 0
// When the input vector has more than one bit set, the encoder should drive its outputs to 0
// When any input bit is X or Z, the corresponding output bits should become X
reg [2:0] out_temp; // out_temp is now a reg, allowing it to be assigned a value procedurally

// Step 4: Implement the encoding logic
// Use a series of conditional statements or logical operations to determine the binary index of the highest active input
always @(*) begin
    // Initialize out_temp to 0
    out_temp = 3'b000;
    
    // Fix: Check if more than one bit is set in the input vector
    // If more than one bit is set, assign out_temp to 0
    if ($countones(in) > 1) begin
        out_temp = 3'b000; // Assign out_temp to 0 if more than one bit is set
    end else if ($countones(in) == 0) begin
        // Fix: If no bits are set, assign out_temp to 0
        out_temp = 3'b000; // Assign out_temp to 0 if no bits are set
    end else begin
        // Check each input bit from most significant to least significant
        // If an input bit is 1, assign the corresponding binary index to out_temp
        if (in[7] == 1'b1) out_temp = 3'b111;
        else if (in[6] == 1'b1) out_temp = 3'b110;
        else if (in[5] == 1'b1) out_temp = 3'b101;
        else if (in[4] == 1'b1) out_temp = 3'b100;
        else if (in[3] == 1'b1) out_temp = 3'b011;
        else if (in[2] == 1'b1) out_temp = 3'b010;
        else if (in[1] == 1'b1) out_temp = 3'b001;
        else if (in[0] == 1'b1) out_temp = 3'b000;
    end
    
    // Fix: If any input bit is X or Z, out_temp should become X
    if ($isunknown(in)) out_temp = 3'bx; // Assign out_temp to X if the input is unknown
end

// Step 5: Assign out_temp to out
// Fix: Use a continuous assignment to assign out_temp to out
assign out = out_temp; // out is now assigned the value of out_temp using a continuous assignment

endmodule