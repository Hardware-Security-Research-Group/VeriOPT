// Module Declaration
module priority_encoder_4to2 (
    input  [3:0] in,   // 4-bit input vector
    output reg [1:0] out, // 2-bit binary output indicating highest-priority active input
    output reg valid  // Output high if any input is active
);

// Combinational Logic for Priority Encoding
always @(*) begin
    // Initialize to default unknown values to handle unknown inputs
    out = 2'bxx; // Fix: Set default output to unknown
    valid = 1'bx; // Fix: Set default valid to unknown

    // Check for unknown states in the input
    if (^in === 1'bx) begin
        // Fix: If any bit of `in` is unknown, propagate unknown to outputs
        out = 2'bxx; // Fix: Propagate unknown state to out
        valid = 1'bx; // Fix: Propagate unknown state to valid
    end else begin
        // Re-initialize to default values indicating no active input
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
    end
end

endmodule