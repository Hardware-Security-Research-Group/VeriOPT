module priority_encoder_4to2 (
    input  [3:0] in,
    output [1:0] out,
    output       valid
);

// Implementation Step 1: Input Handling
// Check if any of the input bits are high
wire any_input_high = in[3] || in[2] || in[1] || in[0];

// Set valid output to 1 if any input is high, 0 otherwise
assign valid = any_input_high;

// Implementation Step 2: Priority Resolution
// Use cascading OR conditions to determine the highest-priority active input
reg [1:0] priority_out;
always @(*) begin
    // Check if the most significant bit (MSB) in[3] is high
    if (in[3]) begin
        // Set out output to 2'b11 (binary index of the highest-priority input)
        priority_out = 2'b11;
    end else if (in[2]) begin
        // Set out output to 2'b10
        priority_out = 2'b10;
    end else if (in[1]) begin
        // Set out output to 2'b01
        priority_out = 2'b01;
    end else if (in[0]) begin
        // Set out output to 2'b00
        priority_out = 2'b00;
    end else begin
        // If none of the above conditions are met, set out output to 2'b00
        priority_out = 2'b00;
    end
end

// Implementation Step 3: Valid Signal Generation
// Already handled in Step 1

// Implementation Step 4: Combinational Logic Implementation
// Assign the priority_out to the out output
assign out = priority_out;

endmodule