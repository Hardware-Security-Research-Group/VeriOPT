// Step 1: Determine the Priority Encoding Logic
// The priority encoder should output the binary index of the highest-priority active input.

module priority_encoder_4to2 (
    input  [3:0] in,
    output reg [1:0] out, 
    output reg valid 
);

// Step 2: Implement the valid signal logic
// The valid signal should be high if any of the inputs are active.
always @(*) begin
    // Fix: Assign valid signal based on input values
    valid = (in[3] | in[2] | in[1] | in[0]); 
end

// Step 3: Implement the output logic for each priority level
// For each priority level, check if the current input is active and none of the higher-priority inputs are active.
// If the condition is met, output the corresponding binary index.
// This can be achieved using a combination of AND and OR operations.
always @(*) begin
    // Fix: Check for X-propagation and assign out and valid signals accordingly
    if ($isunknown(in)) begin 
        // Assign out to 2'bxx for X-propagation
        out = 2'bxx; 
        // Assign valid to 1'bx for X-propagation
        valid = 1'bx; 
    end else if (in[3]) begin 
        // Output 11 for highest priority
        out = 2'b11; 
        // Set valid to 1 for highest priority
        valid = 1'b1;
    end else if (in[2]) begin 
        // Output 10 for next priority
        out = 2'b10; 
        // Set valid to 1 for next priority
        valid = 1'b1;
    end else if (in[1]) begin 
        // Output 01 for next priority
        out = 2'b01; 
        // Set valid to 1 for next priority
        valid = 1'b1;
    end else if (in[0]) begin 
        // Output 00 for lowest priority
        out = 2'b00; 
        // Set valid to 1 for lowest priority
        valid = 1'b1;
    end else begin
        // Default output when no inputs are active
        out = 2'b00; 
        // Set valid to 0 when no inputs are active
        valid = 1'b0;
    end
end

// Step 4: Handle the case when no inputs are active
// If none of the inputs are active, the valid signal should be 0, and the out[1:0] should be a default value (e.g., 00).
// This is already handled by the valid signal logic in Step 2 and the default output in Step 3.

// Step 5: Combine the logic into a single module
// The final module should include all the logic from the previous steps and output the out[1:0] and valid signals based on the input in[3:0].
// This is already implemented above.

endmodule