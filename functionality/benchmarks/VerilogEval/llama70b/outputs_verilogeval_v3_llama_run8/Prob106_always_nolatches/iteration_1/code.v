// Module TopModule to recognize arrow keys
module TopModule(
    input [15:0] scancode,
    output reg left, // Changed output port type from wire to reg
    output reg down, // Changed output port type from wire to reg
    output reg right, // Changed output port type from wire to reg
    output reg up // Changed output port type from wire to reg
);

// Step 1: Declare the module TopModule with the specified interface
//         (already done in the module declaration above)

// Step 2: Use a case statement to map scancodes to arrow keys
// Step 3: Implement the case statement in Verilog
always @(*) begin
    // Initialize output ports to avoid undefined behavior
    left = 1'b0; // Initialize left output to 0
    down = 1'b0; // Initialize down output to 0
    right = 1'b0; // Initialize right output to 0
    up = 1'b0; // Initialize up output to 0
    
    // Step 2: Use a case statement to check the value of scancode
    case (scancode)
        // Case 1: scancode equals 16'he06b, assert left output
        16'he06b: begin
            left = 1'b1; // Assert left output
        end
        // Case 2: scancode equals 16'he072, assert down output
        16'he072: begin
            down = 1'b1; // Assert down output
        end
        // Case 3: scancode equals 16'he074, assert right output
        16'he074: begin
            right = 1'b1; // Assert right output
        end
        // Case 4: scancode equals 16'he075, assert up output
        16'he075: begin
            up = 1'b1; // Assert up output
        end
        // Default case: if none of the above cases match, do nothing
        default: begin
            // Do nothing, output ports are already initialized to 0
        end
    endcase
end

// Step 4: Ensure the module is synthesizable
//         (already done by using only synthesizable Verilog constructs)

endmodule