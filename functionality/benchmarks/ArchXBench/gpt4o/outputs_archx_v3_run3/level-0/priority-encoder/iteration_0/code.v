module priority_encoder_4to2 (
    input  [3:0] in,
    output reg [1:0] out,
    output reg      valid
);

// Step 2: Determine the Validity of Inputs
// The `valid` output is high if any bit in `in[3:0]` is '1'.
always @(*) begin
    valid = (in[3] | in[2] | in[1] | in[0]);
end

// Step 3: Implement Priority Encoding Logic
// Assign the binary index to `out` based on the highest-priority input that is '1'.
always @(*) begin
    if (in[3]) begin
        out = 2'b11; // Highest priority: in[3]
    end else if (in[2]) begin
        out = 2'b10; // Next priority: in[2]
    end else if (in[1]) begin
        out = 2'b01; // Next priority: in[1]
    end else if (in[0]) begin
        out = 2'b00; // Lowest priority: in[0]
    end else begin
        out = 2'b00; // Default case: no input is active
    end
end

endmodule