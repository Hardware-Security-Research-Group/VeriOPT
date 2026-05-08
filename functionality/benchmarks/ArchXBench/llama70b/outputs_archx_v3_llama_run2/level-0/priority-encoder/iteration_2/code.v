// Define the Module and Ports
module priority_encoder_4to2 (
    input  [3:0] in,
    output reg [1:0] out, 
    output reg valid
);

// Determine Priority Logic
// The highest priority is given to the most significant bit (MSB) of the input vector in[3:0]
// The priority order from highest to lowest is: in[3], in[2], in[1], in[0]

// Implement Priority Encoder Logic
// Use combinational logic to check each input bit from highest to lowest priority
// When an active input (high) is found, set the corresponding binary index in out[1:0]
// If multiple inputs are high, the highest-priority one should be chosen
always @(*) begin
    // Fix: Added a check for unknown input values
    if ($isunknown(in)) begin
        // If the input is unknown, set the output to unknown
        out = 2'bx; // Fix: Set out to unknown
        valid = 1'bx; // Fix: Set valid to unknown
    end else begin
        out = 2'b00;
        valid = 1'b0;

        // Generate Valid Signal
        // The valid output should be set to 1 if any of the input bits are high
        // This can be achieved using an OR operation across all input bits
        if (in[3] || in[2] || in[1] || in[0]) begin
            valid = 1'b1;
        end

        // Check inputs from highest to lowest priority
        if (in[3]) begin
            // If in[3] is high, set out to 11 (binary index of in[3])
            out = 2'b11;
        end else if (in[2]) begin
            // If in[2] is high, set out to 10 (binary index of in[2])
            out = 2'b10;
        end else if (in[1]) begin
            // If in[1] is high, set out to 01 (binary index of in[1])
            out = 2'b01;
        end else if (in[0]) begin
            // If in[0] is high, set out to 00 (binary index of in[0])
            out = 2'b00;
        end
    end
end

// Combine Logic for Final Output
// Ensure that the logic for determining out[1:0] and valid is correctly combined
// The module should not have any sequential logic (e.g., registers, latches) to keep it purely combinational
// This is achieved by using always @(*) block for combinational logic

// Test and Verify (Not applicable here, as it's a design module)
endmodule