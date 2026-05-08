module binary_encoder_8to3 (
    input  [7:0] in,
    output [2:0] out
);

// Step 1: Define the Module
// We have already defined the module name, input port, and output port above.
// Step 1a: Define the module name as binary_encoder_8to3.
// Step 1b: Define the input port in as an 8-bit vector.
// Step 1c: Define the output port out as a 3-bit vector.

// Step 2: Check for Invalid Input
// Step 2a: Check if more than one input bit is high.
// We will use a conditional statement to check this condition.
reg [7:0] in_temp;
assign in_temp = in;

// Step 2b: If more than one input bit is high, drive the output to 0.
// We will use the $countones function to count the number of high bits.
reg [2:0] out_temp;
always @(*) begin
    if ($isunknown(in)) begin
        // Step 4: Handle Unknown Input Values
        // If any input bit is unknown, propagate the unknown value to the output.
        out_temp = 3'bx;
    end else if ($countones(in) > 1) begin
        // Step 2b: If more than one input bit is high, drive the output to 0.
        out_temp = 3'b000;
    end else if ($countones(in) == 0) begin
        // Step 2c: Check if no input bits are high.
        // Step 2d: If no input bits are high, drive the output to 0.
        out_temp = 3'b000;
    end else begin
        // Step 3: Encode the Input
        // Step 3a: Check each input bit from in[7] to in[0].
        // Step 3b: If an input bit is high, calculate its corresponding binary index.
        // Step 3c: Assign the calculated binary index to the output out.
        case (1'b1)
            in[0]: out_temp = 3'b000;
            in[1]: out_temp = 3'b001;
            in[2]: out_temp = 3'b010;
            in[3]: out_temp = 3'b011;
            in[4]: out_temp = 3'b100;
            in[5]: out_temp = 3'b101;
            in[6]: out_temp = 3'b110;
            in[7]: out_temp = 3'b111;
            default: out_temp = 3'b000;
        endcase
    end
end

// Step 5: Combinational Logic
// We have used purely combinational logic to implement the encoder.
assign out = out_temp;

// Step 5a: Use purely combinational logic to implement the encoder.
// We have already implemented the encoder using combinational logic.
// Step 5b: Ensure that the design does not contain any sequential elements.
// We have not used any sequential elements in our design.

endmodule