// Define the TopModule according to the given specifications.
module TopModule (
    input [15:0] scancode, // Step 1: Declare input ports
    output reg left,       // Step 1: Declare output ports
    output reg down,
    output reg right,
    output reg up
);

    // Step 2: Define parameters for scancodes
    parameter LEFT_ARROW  = 16'he06b;
    parameter DOWN_ARROW  = 16'he072;
    parameter RIGHT_ARROW = 16'he074;
    parameter UP_ARROW    = 16'he075;

    // Step 3: Implement logic for arrow key detection
    always @* begin
        // Default all outputs to 0
        left = 0;
        down = 0;
        right = 0;
        up = 0;

        // Check scancode and assert the corresponding output
        case (scancode)
            LEFT_ARROW:  left = 1;  // If scancode matches LEFT_ARROW, set left to 1
            DOWN_ARROW:  down = 1;  // If scancode matches DOWN_ARROW, set down to 1
            RIGHT_ARROW: right = 1; // If scancode matches RIGHT_ARROW, set right to 1
            UP_ARROW:    up = 1;    // If scancode matches UP_ARROW, set up to 1
            default: begin
                // Step 4: Default case - outputs remain 0
            end
        endcase
    end

endmodule