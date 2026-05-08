module TopModule (
    input [15:0] scancode,  // 16-bit input for scancode
    output reg left,        // Output for left arrow key
    output reg down,        // Output for down arrow key
    output reg right,       // Output for right arrow key
    output reg up           // Output for up arrow key
);

// Implementation Step 2: Process the Scancode Input
always @(*) begin
    // Implementation Step 3: Map Scancodes to Arrow Keys using a case statement
    case (scancode)
        16'he06b: begin
            left = 1;   // Set left output when scancode is for left arrow
            down = 0;
            right = 0;
            up = 0;
        end
        16'he072: begin
            left = 0;
            down = 1;   // Set down output when scancode is for down arrow
            right = 0;
            up = 0;
        end
        16'he074: begin
            left = 0;
            down = 0;
            right = 1;  // Set right output when scancode is for right arrow
            up = 0;
        end
        16'he075: begin
            left = 0;
            down = 0;
            right = 0;
            up = 1;     // Set up output when scancode is for up arrow
        end
        default: begin
            left = 0;   // Set all outputs to 0 for any other scancode
            down = 0;
            right = 0;
            up = 0;
        end
    endcase
end

endmodule