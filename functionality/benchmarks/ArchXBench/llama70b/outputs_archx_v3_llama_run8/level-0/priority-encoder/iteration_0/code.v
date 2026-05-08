// Step 1: Define the Module and Inputs/Outputs
module priority_encoder_4to2 (
    input  [3:0] in,
    output [1:0] out,
    output       valid
);

// Step 2: Determine the Priority Encoding Logic
// We will use a cascading OR condition to determine the highest-priority active input

// Step 3: Implement the Combinational Logic
// Use combinational logic to implement the priority encoding logic
// If the MSB (in[3]) is high, output out[1:0] = 2'b11
// If the MSB is low and the next bit (in[2]) is high, output out[1:0] = 2'b10
// If the first two bits are low and the next bit (in[1]) is high, output out[1:0] = 2'b01
// If the first three bits are low and the LSB (in[0]) is high, output out[1:0] = 2'b00
assign out[1] = (in[3] || (in[2] && !in[3])) ? 1'b1 : (in[1] && !(in[3] || in[2])) ? 1'b1 : 1'b0;
assign out[0] = (in[1] && !(in[3] || in[2])) ? 1'b1 : in[0] ? 1'b1 : 1'b0;

// Step 4: Implement the Valid Signal Logic
// The valid signal should be high if any input is active
// We can use a simple OR gate to check if any input is high
// If any input is high, output valid = 1'b1
// If all inputs are low, output valid = 1'b0
assign valid = in[3] || in[2] || in[1] || in[0];

// Step 5: Combine the Logic
// Combine the priority encoding logic and the valid signal logic to create the final output
// No additional logic is needed as the outputs are already assigned above

endmodule