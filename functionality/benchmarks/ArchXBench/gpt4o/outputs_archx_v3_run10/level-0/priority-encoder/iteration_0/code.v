// Module Declaration
module priority_encoder_4to2 (
    input  [3:0] in,   // 4-bit input vector
    output reg [1:0] out, // 2-bit binary output indicating highest-priority active input
    output reg valid  // Output high if any input is active
);

// Combinational Logic for Priority Encoding
always @(*) begin
    // Initialize to default values
    out = 2'b00;
    valid = 1'b0;

    // Check for highest-priority active input and assign output
    if (in[3]) begin
        // Step 2a: If in[3] is high, set out to 2'b11
        out = 2'b11;
        valid = 1'b1;
    end else if (in[2]) begin
        // Step 2b: If in[2] is high, set out to 2'b10
        out = 2'b10;
        valid = 1'b1;
    end else if (in[1]) begin
        // Step 2c: If in[1] is high, set out to 2'b01
        out = 2'b01;
        valid = 1'b1;
    end else if (in[0]) begin
        // Step 2d: If in[0] is high, set out to 2'b00
        out = 2'b00;
        valid = 1'b1;
    end
    // Step 3: valid is set to high if any input is active
end

endmodule