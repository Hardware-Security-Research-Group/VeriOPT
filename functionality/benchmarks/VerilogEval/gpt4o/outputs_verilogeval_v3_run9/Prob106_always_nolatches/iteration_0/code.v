module TopModule (
    input [15:0] scancode,
    output reg left,
    output reg down,
    output reg right,
    output reg up
);

// Step 1: Define constants for each arrow key scancode
localparam LEFT_ARROW  = 16'he06b;
localparam DOWN_ARROW  = 16'he072;
localparam RIGHT_ARROW = 16'he074;
localparam UP_ARROW    = 16'he075;

// Step 2: Internal Logic and Output Assignment
always @(*) begin
    // Step 3: Case Statement Logic
    case (scancode)
        LEFT_ARROW: begin
            // Scancode matches left arrow key, assert left output
            left = 1;
            down = 0;
            right = 0;
            up = 0;
        end
        DOWN_ARROW: begin
            // Scancode matches down arrow key, assert down output
            left = 0;
            down = 1;
            right = 0;
            up = 0;
        end
        RIGHT_ARROW: begin
            // Scancode matches right arrow key, assert right output
            left = 0;
            down = 0;
            right = 1;
            up = 0;
        end
        UP_ARROW: begin
            // Scancode matches up arrow key, assert up output
            left = 0;
            down = 0;
            right = 0;
            up = 1;
        end
        default: begin
            // Default Case: No arrow key matched, de-assert all outputs
            left = 0;
            down = 0;
            right = 0;
            up = 0;
        end
    endcase
end

endmodule