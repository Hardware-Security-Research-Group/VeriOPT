module priority_encoder_4to2 (
    input  [3:0] in,
    output reg [1:0] out, 
    output reg valid
);

// Implementation Step 1: Combinational Logic for Valid Signal
// The valid signal should be high if any of the inputs in[3:0] are high
always @(*) begin
    // Fix: Added a check for X inputs and handle them accordingly
    if (in[3] === 1'bx || in[2] === 1'bx || in[1] === 1'bx || in[0] === 1'bx) begin
        // If any input is X, set valid to X
        valid = 1'bx; 
    end else begin
        // Using OR operator to check for any high input
        valid = (in[3] | in[2] | in[1] | in[0]); 
    end
end

// Implementation Step 2-4: Priority Encoding Logic and Output Logic for out[1:0]
// Using cascading logic to determine the highest-priority active input
always @(*) begin
    // Fix: Added a check for X inputs and handle them accordingly
    if (in[3] === 1'bx || in[2] === 1'bx || in[1] === 1'bx || in[0] === 1'bx) begin
        // If any input is X, set out to XX
        out = 2'bx; 
    end else begin
        // Implementation Step 3: Output Logic for out[1:0]
        // Fix: Changed the logic to correctly determine the highest-priority active input
        if (in[3]) out = 2'b11; // Highest priority input
        else if (in[2]) out = 2'b10; // Second highest priority input
        else if (in[1]) out = 2'b01; // Third highest priority input
        else if (in[0]) out = 2'b00; // Lowest priority input
        else out = 2'b00; // Default output if no input is high
        // Fix: Removed the case statement and replaced it with if-else statements
    end
end

// No need for explicit Implementation Step 5 (Module Definition) as it's defined at the top

// No need for explicit Implementation Step 6 (Testing and Verification) as it's not part of the code

endmodule