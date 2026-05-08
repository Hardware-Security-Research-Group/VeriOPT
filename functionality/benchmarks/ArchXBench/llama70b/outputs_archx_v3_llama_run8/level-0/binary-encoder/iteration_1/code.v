module binary_encoder_8to3 (
    input  [7:0] in,
    output [2:0] out
);

// Step 1: Input Validation
// Check if the input vector has exactly one bit set (one-hot input)
wire one_hot_check;
assign one_hot_check = (in[0] + in[1] + in[2] + in[3] + in[4] + in[5] + in[6] + in[7]) == 1;

// Step 2: Combinational Logic
// Design a purely combinational circuit to reduce the 8-bit input to a 3-bit binary output
// Use logic gates (AND, OR, NOT) to implement the encoder
// No explicit combinational logic is needed here, we can use a case statement to generate the output

// Step 3: Output Generation
// Generate the 3-bit binary output based on the index of the highest active input
// Use the input bits to determine the corresponding binary index
reg [2:0] binary_index;
always @(*) begin
    // Step 4: Error Handling
    // Handle cases where the input vector has no bits set or more than one bit set
    // If the input vector has no bits set or more than one bit set, set the output to 0
    if (!one_hot_check) begin
        binary_index = 3'b000;
    end else begin
        // Step 3: Output Generation
        // Generate the 3-bit binary output based on the index of the highest active input
        // Use the input bits to determine the corresponding binary index
        case (in)
            8'b00000001: binary_index = 3'b000;
            8'b00000010: binary_index = 3'b001;
            8'b00000100: binary_index = 3'b010;
            8'b00001000: binary_index = 3'b011;
            8'b00010000: binary_index = 3'b100;
            8'b00100000: binary_index = 3'b101;
            8'b01000000: binary_index = 3'b110;
            8'b10000000: binary_index = 3'b111;
            default: binary_index = 3'b000;
        endcase
    end
end

// Step 5: X or Z Propagation
// Ensure that any X or Z on any input bit propagates through to the corresponding output bits
// Use the $isunknown system function to check if any of the input bits are X or Z
wire x_propagation;
assign x_propagation = $isunknown(in);
reg [2:0] final_out;
always @(*) begin
    // Fix: Handle X-propagation by setting the output to xxx if any input bit is X or Z
    if (x_propagation) begin
        final_out = 3'bxxx; // Fix: Set output to xxx if any input bit is X or Z
    end else begin
        final_out = binary_index;
    end
end

// Step 6: Module Implementation
// Implement the binary encoder module using the designed logic
assign out = final_out;

endmodule