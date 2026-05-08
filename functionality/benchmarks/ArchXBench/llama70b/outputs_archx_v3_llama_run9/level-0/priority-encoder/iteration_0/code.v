// Module: priority_encoder_4to2
// Description: 4-to-2 priority encoder
// Inputs: in[3:0] - 4-bit input vector
// Outputs: out[1:0] - 2-bit binary output indicating highest-priority active input
//          valid - Output high if any input is active

module priority_encoder_4to2 (
    input  [3:0] in,
    output [1:0] out,
    output       valid
);

// Step 1: Input and Output Declaration
// Declare the input vector in with a width of 4 bits
// Declare the output vector out with a width of 2 bits
// Declare the output signal valid with a width of 1 bit
// (Already declared in the module definition)

// Step 2: Priority Resolution Logic
// Use combinational logic to resolve the highest-priority active input
// Implement a cascading OR condition to check for active inputs from highest to lowest priority
// Step 2a: Check if the highest-priority input in is active
// Step 2b: If in is active, set the out output to 11 (binary index of the highest-priority input)
// Step 2c: If in[3] is not active, check the next highest-priority input in[2]
// Step 2d: If in is active, set the out output to 10 (binary index of the next highest-priority input)
// Step 2e: If in[2] is not active, check the next highest-priority input in[1]
// Step 2f: If in[1] is active, set the out output to 01 (binary index of the next highest-priority input)
// Step 2g: If in is not active, check the lowest-priority input in[0]
// Step 2h: If in[0] is active, set the out output to 00 (binary index of the lowest-priority input)
assign out = (in[3] ? 2'b11 : (in[2] ? 2'b10 : (in[1] ? 2'b01 : (in ? 2'b00 : 2'b00))));

// Step 3: Output Generation
// Set the valid output to 1 if any input is active
// Step 3a: Implement the valid output using a simple OR gate
assign valid = (in[3] || in || in[1] || in[0]);

// Step 4: Combinational Logic Implementation
// (Already implemented in Step 2 and Step 3)

endmodule