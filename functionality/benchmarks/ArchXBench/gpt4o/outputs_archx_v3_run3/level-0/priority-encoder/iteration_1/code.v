module priority_encoder_4to2 (
    input  [3:0] in,
    output reg [1:0] out,
    output reg      valid
);

// Fix: Handle Undefined Inputs for Valid Signal
// The `valid` output is set to 'x' if any bit in `in[3:0]` is undefined ('x').
always @(*) begin
    if (^in === 1'bx) begin
        valid = 1'bx; // Fix: Set valid to 'x' for undefined inputs
    end else begin
        valid = (in[3] | in[2] | in[1] | in[0]); // Determine validity if inputs are defined
    end
end

// Fix: Handle Undefined Inputs for Output Signal
// Assign the binary index to `out` based on the highest-priority input that is '1'.
// Set `out` to 'xx' if any input is undefined.
always @(*) begin
    if (^in === 1'bx) begin
        out = 2'bxx; // Fix: Set out to 'xx' for undefined inputs
    end else if (in[3]) begin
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