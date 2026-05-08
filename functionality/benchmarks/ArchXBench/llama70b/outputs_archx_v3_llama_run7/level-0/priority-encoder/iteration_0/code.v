module priority_encoder_4to2 (
    input  [3:0] in,
    output [1:0] out,
    output       valid
);

// Step 1: Input and Output Declaration
// in is a 4-bit input vector, out is a 2-bit output vector, and valid is a 1-bit output signal

// Step 2: Priority Encoder Logic
// Use cascading OR conditions to resolve priorities
wire [1:0] priority_3 = (in[3] == 1'b1) ? 2'b11 : 2'b00; // highest priority
wire [1:0] priority_2 = (in[2] == 1'b1 && in[3] == 1'b0) ? 2'b10 : 2'b00; // second highest priority
wire [1:0] priority_1 = (in[1] == 1'b1 && in[3:2] == 2'b00) ? 2'b01 : 2'b00; // third highest priority
wire [1:0] priority_0 = (in[0] == 1'b1 && in[3:1] == 3'b000) ? 2'b00 : 2'b00; // lowest priority

// Step 3: Valid Signal Generation
// Set valid to 1 if any input is active, and 0 otherwise
assign valid = (in == 4'b0000) ? 1'b0 : 1'b1;

// Step 4: Output Encoding
// Encode the index of the highest-priority active input into a 2-bit binary output out
assign out = (priority_3 != 2'b00) ? priority_3 :
             (priority_2 != 2'b00) ? priority_2 :
             (priority_1 != 2'b00) ? priority_1 :
             priority_0;

// Step 5: Combinational Logic Implementation
// The above logic is already combinational, so no additional implementation is needed

endmodule