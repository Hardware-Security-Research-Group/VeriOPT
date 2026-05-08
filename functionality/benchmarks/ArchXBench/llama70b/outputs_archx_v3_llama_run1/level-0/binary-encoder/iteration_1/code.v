// Implementation of the 8-to-3 binary encoder

// Step 1: Define the Module and Ports
module binary_encoder_8to3 (
    input  [7:0] in,
    output reg [2:0] out // Change out to reg type to allow assignment
);

// Step 2: Determine the Output Logic
// Since this is a one-hot encoder, only one input bit should be high at a time.
// The output out[2:0] should represent the binary index of the high input bit.
// For example, if in[0] is high, out should be 3'b000, if in[1] is high, out should be 3'b001, and so on, up to in[7] being high, where out should be 3'b111.

// Step 3: Handle Invalid Input Conditions
// If no input bits are high or more than one input bit is high, the output should be 3'b000.
// If any input bit is X or Z, the corresponding output bits should also be X.
reg [7:0] temp_in;
assign temp_in = in;

// Step 4: Implement the Encoder Logic
// Use purely combinational logic to implement the encoder.
// The logic can be implemented using conditional statements or logical operations to determine the output based on the input.
always @(*) begin
    // Initialize out to 0
    out = 3'b000; // Assign a default value to out
    
    // Check if any input bit is X or Z
    if ($isunknown(in)) begin
        // If any input bit is X or Z, the corresponding output bits should also be X
        out = 3'bx;
    end else begin
        // Check if no input bits are high
        if (~(|in)) begin
            // If no input bits are high, the output should be 3'b000
            out = 3'b000;
        end else if (($countones(in) > 1)) begin
            // If more than one input bit is high, the output should be 3'b000
            out = 3'b000;
        end else begin
            // Check if exactly one input is high
            case (in)
                8'b00000001: out = 3'b000;
                8'b00000010: out = 3'b001;
                8'b00000100: out = 3'b010;
                8'b00001000: out = 3'b011;
                8'b00010000: out = 3'b100;
                8'b00100000: out = 3'b101;
                8'b01000000: out = 3'b110;
                8'b10000000: out = 3'b111;
                default: out = 3'b000;
            endcase
        end
    end
end

// Step 5: Write the Verilog Code
// The above code implements the binary encoder logic
// Simplified the logic using a case statement to reduce the number of if-else statements

// Step 6: Note on Testing the Module
// Although testing the module is not implemented here, it is essential to verify the functionality of the module using a testbench.

endmodule