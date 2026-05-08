module TopModule(
    input [15:0] scancode,  // 16-bit input for scancode
    output reg left,        // Output for left arrow key
    output reg down,        // Output for down arrow key
    output reg right,       // Output for right arrow key
    output reg up           // Output for up arrow key
);

// Implementation step 3: Case statement for scancode mapping
always @(*) begin
    // Default all outputs to 0
    left = 0;
    down = 0;
    right = 0;
    up = 0;

    // Check scancode and assign corresponding output
    case (scancode)
        16'he06b: left = 1;   // Scancode for left arrow key
        16'he072: down = 1;   // Scancode for down arrow key
        16'he074: right = 1;  // Scancode for right arrow key
        16'he075: up = 1;     // Scancode for up arrow key
        default: begin
            // Default case: all outputs remain 0
        end
    endcase
end

endmodule