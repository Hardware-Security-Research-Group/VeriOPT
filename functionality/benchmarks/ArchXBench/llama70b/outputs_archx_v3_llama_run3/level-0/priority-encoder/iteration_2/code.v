module priority_encoder_4to2 (
    input  [3:0] in,
    output reg [1:0] out, // Fix: Changed output type to reg
    output reg valid // Fix: Changed output type to reg
);

// Implementation Step 1: Combinational Logic for Valid Signal
// The valid signal should be high if any of the inputs in[3:0] are high
always @(*) begin
    // Fix: Changed the logic to correctly determine the valid signal
    valid = (in[3] | in[2] | in[1] | in[0]); // Using OR operator to check for any high input
end

// Implementation Step 2-4: Priority Encoding Logic and Output Logic for out[1:0]
// Using cascading logic to determine the highest-priority active input
always @(*) begin
    // Implementation Step 3: Output Logic for out[1:0]
    // Fix: Changed the logic to correctly determine the highest-priority active input
    if (in[3]) out = 2'b11; // Highest priority input
    else if (in[2]) out = 2'b10; // Second highest priority input
    else if (in[1]) out = 2'b01; // Third highest priority input
    else if (in[0]) out = 2'b00; // Lowest priority input
    else out = 2'b00; // Default output if no input is high
    // Fix: Removed the case statement and replaced it with if-else statements
end

// No need for explicit Implementation Step 5 (Module Definition) as it's defined at the top

// No need for explicit Implementation Step 6 (Testing and Verification) as it's not part of the code

endmodule