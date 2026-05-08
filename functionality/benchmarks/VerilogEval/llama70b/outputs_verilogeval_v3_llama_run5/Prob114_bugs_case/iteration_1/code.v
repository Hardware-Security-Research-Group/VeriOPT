// Step 1: Define the Module and Ports
module TopModule(
    input [7:0] code,
    output reg [3:0] out, // Declare out as reg
    output reg valid // Declare valid as reg
);

// Step 2: Define the Scancodes
parameter KEY_0 = 8'h45; // Scancode for key 0
parameter KEY_1 = 8'h16; // Scancode for key 1
parameter KEY_2 = 8'h1e; // Scancode for key 2
parameter KEY_3 = 8'h26; // Scancode for key 3
parameter KEY_4 = 8'h25; // Scancode for key 4
parameter KEY_5 = 8'h2e; // Scancode for key 5
parameter KEY_6 = 8'h36; // Scancode for key 6
parameter KEY_7 = 8'h3d; // Scancode for key 7
parameter KEY_8 = 8'h3e; // Scancode for key 8
parameter KEY_9 = 8'h46; // Scancode for key 9

// Step 3: Implement the Logic
// Using a case statement to compare the input code with the defined scancodes
always @(code) begin
    case (code)
        // Step 3a: Check for key 0 scancode
        KEY_0: begin
            out = 4'd0; // Set out to 0
            valid = 1'b1; // Set valid to 1
        end
        // Step 3b: Check for key 1 scancode
        KEY_1: begin
            out = 4'd1; // Set out to 1
            valid = 1'b1; // Set valid to 1
        end
        // Step 3c: Check for key 2 scancode
        KEY_2: begin
            out = 4'd2; // Set out to 2
            valid = 1'b1; // Set valid to 1
        end
        // Step 3d: Check for key 3 scancode
        KEY_3: begin
            out = 4'd3; // Set out to 3
            valid = 1'b1; // Set valid to 1
        end
        // Step 3e: Check for key 4 scancode
        KEY_4: begin
            out = 4'd4; // Set out to 4
            valid = 1'b1; // Set valid to 1
        end
        // Step 3f: Check for key 5 scancode
        KEY_5: begin
            out = 4'd5; // Set out to 5
            valid = 1'b1; // Set valid to 1
        end
        // Step 3g: Check for key 6 scancode
        KEY_6: begin
            out = 4'd6; // Set out to 6
            valid = 1'b1; // Set valid to 1
        end
        // Step 3h: Check for key 7 scancode
        KEY_7: begin
            out = 4'd7; // Set out to 7
            valid = 1'b1; // Set valid to 1
        end
        // Step 3i: Check for key 8 scancode
        KEY_8: begin
            out = 4'd8; // Set out to 8
            valid = 1'b1; // Set valid to 1
        end
        // Step 3j: Check for key 9 scancode
        KEY_9: begin
            out = 4'd9; // Set out to 9
            valid = 1'b1; // Set valid to 1
        end
        // Step 3k: Default case (no match)
        // If the input code does not match any of the defined scancodes, set out to 0 and valid to 0
        default: begin
            out = 4'd0; // Set out to 0 (default)
            valid = 1'b0; // Set valid to 0 (default)
        end
    endcase
    // Step 4: Assign Outputs
    // The outputs are being assigned directly in the case statement above
    // No additional assignment is needed
end

// Module description:
// This module recognizes 8-bit keyboard scancodes for keys 0 through 9
// It indicates whether one of the 10 cases were recognized (valid), and if so, which key was detected

endmodule