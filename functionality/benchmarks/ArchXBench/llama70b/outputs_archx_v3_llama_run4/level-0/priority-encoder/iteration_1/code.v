module priority_encoder_4to2 (
    input  [3:0] in,
    output [1:0] out,
    output       valid
);

// Implementation Step 1: Input Handling
// Check if any of the input bits are high
// Fix: Use $isunknown to handle 'xxxx' input
assign valid = $isunknown(in) ? 1'bx : (|in); // Set valid to 'x' if input is unknown, otherwise check if any input bit is high

// Implementation Step 2: Priority Resolution
// Use cascading OR conditions to determine the highest-priority active input
// Fix: Use $isunknown to handle 'xxxx' input
wire [1:0] priority_out;
assign priority_out = $isunknown(in) ? 2'bx : // Set out to 'xx' if input is unknown
                     (in[3]) ? 2'b11 : // Check if most significant bit (MSB) in[3] is high
                     (in[2]) ? 2'b10 : // Check if second most significant bit in[2] is high
                     (in[1]) ? 2'b01 : // Check if third most significant bit in[1] is high
                     (in[0]) ? 2'b00 : // Check if least significant bit in[0] is high
                     2'b00; // If none of the above conditions are met, set out to 2'b00

// Implementation Step 3: Valid Signal Generation
// Already handled in Step 1

// Implementation Step 4: Combinational Logic Implementation
// Assign the priority_out to the out output
assign out = priority_out; // Assign the resolved priority out to the out output

endmodule