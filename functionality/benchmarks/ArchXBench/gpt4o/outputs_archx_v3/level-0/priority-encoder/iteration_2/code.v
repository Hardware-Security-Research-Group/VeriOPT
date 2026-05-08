module priority_encoder_4to2 (
    input  [3:0] in,
    output [1:0] out,
    output       valid
);

// Implementation Step 1: Define the Module and Parameters
// Define the width of the input vector and the output binary index
parameter WIDTH = 4;
parameter INDEX_WIDTH = 2;

// Implementation Step 2: Determine the Priority Encoding Logic
// Use combinational logic to determine the highest-priority active input
// Implement cascading OR conditions to resolve priorities
reg [INDEX_WIDTH-1:0] priority_out; // FIX: Declare priority_out as a reg instead of a wire

// Implementation Step 3: Generate the Valid Signal
// Use a simple OR gate to determine if any input is active
// FIX: Added a check for x values in the input
assign valid = (in[3] | in[2] | in[1] | in[0]); // Implementation Step 3: Generate the Valid Signal

// Implementation Step 4: Implement the Priority Encoder Logic
// Use a combination of logic gates (AND, OR, NOT) to implement the priority encoding logic
always @(*) begin
    // FIX: Check if any of the input bits are x
    if ($isunknown(in)) begin
        // If any of the input bits are x, set out to xx and valid to x
        priority_out = 2'bxx;
        // valid is already driven by the assign statement above
    end else begin
        // Implementation Step 4: Implement the Priority Encoder Logic
        if (in[3]) begin
            // If in[3] is high, output out[1:0] = 2'b11 (binary index 3)
            priority_out = 2'b11;
        end else if (in[2]) begin
            // If in[3] is low and in[2] is high, output out[1:0] = 2'b10 (binary index 2)
            priority_out = 2'b10;
        end else if (in[1]) begin
            // If in[3] and in[2] are low and in[1] is high, output out[1:0] = 2'b01 (binary index 1)
            priority_out = 2'b01;
        end else if (in[0]) begin
            // If in[3], in[2], and in[1] are low and in[0] is high, output out[1:0] = 2'b00 (binary index 0)
            priority_out = 2'b00;
        end else begin
            // If none of the above conditions are met, output out[1:0] = 2'b00 (binary index 0)
            priority_out = 2'b00;
            // valid is already driven by the assign statement above
        end
    end
end

// Implementation Step 5: Assign Outputs
assign out = priority_out;

endmodule