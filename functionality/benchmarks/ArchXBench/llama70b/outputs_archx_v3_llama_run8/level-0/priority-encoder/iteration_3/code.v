// Step 1: Define the Module and Inputs/Outputs
module priority_encoder_4to2 (
    input  [3:0] in,
    output reg [1:0] out, 
    output reg valid
);

// Step 2: Determine the Priority Encoding Logic
// We will use a case statement to determine the highest-priority active input

// Step 3: Implement the Combinational Logic
// Use combinational logic to implement the priority encoding logic
// If the MSB (in[3]) is high, output out[1:0] = 2'b11
// If the MSB is low and the next bit (in[2]) is high, output out[1:0] = 2'b10
// If the first two bits are low and the next bit (in[1]) is high, output out[1:0] = 2'b01
// If the first three bits are low and the LSB (in[0]) is high, output out[1:0] = 2'b00
// Fix: Using a case statement to correctly handle the priority of the inputs
always @(*) begin
    // Fix: Check if in is unknown (xxxx) and assign out to unknown value
    if (in === 4'bx) begin 
        out = 2'bx; // Assign out to unknown value
        valid = 1'bx; // Assign valid to unknown value
    end else begin
        // Fix: Use a case statement to correctly handle the priority of the inputs
        case (1'b1)
            in[3]: begin // Highest priority input
                // Fix: Output out[1:0] = 2'b11 when in[3] is high
                out = 2'b11;
            end
            in[2]: begin // Next highest priority input
                // Fix: Output out[1:0] = 2'b10 when in[2] is high and in[3] is low
                out = 2'b10;
            end
            in[1]: begin // Next highest priority input
                // Fix: Output out[1:0] = 2'b01 when in[1] is high and in[3] and in[2] are low
                out = 2'b01;
            end
            in[0]: begin // Lowest priority input
                // Fix: Output out[1:0] = 2'b00 when in[0] is high and in[3], in[2], and in[1] are low
                out = 2'b00;
            end
            default: begin // No input is high
                // Fix: Output out[1:0] = 2'b00 when no input is high
                out = 2'b00;
            end
        endcase
        // Fix: Assign valid to 1 when any input is high, and 0 otherwise
        valid = (in[3] || in[2] || in[1] || in[0])? 1'b1 : 1'b0;
    end
end

// Step 4: Implement the Valid Signal Logic
// The valid signal should be high if any input is active
// Fix: Already implemented in the always block above

// Step 5: Combine the Logic
// Combine the priority encoding logic and the valid signal logic to create the final output
// No additional logic is needed as the outputs are already assigned above

endmodule