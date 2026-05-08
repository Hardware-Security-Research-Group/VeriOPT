module TopModule (
    input [15:0] scancode, // 16-bit input for scancode
    output reg left,       // Output for left arrow key
    output reg down,       // Output for down arrow key
    output reg right,      // Output for right arrow key
    output reg up          // Output for up arrow key
);

// Step 3: Scancode Mapping Logic
always @(*) begin
    // Default case: Deassert all outputs
    left = 0;
    down = 0;
    right = 0;
    up = 0;

    // Check the scancode and set outputs accordingly
    case (scancode)
        16'he06b: begin
            // Scancode for left arrow key
            left = 1;
        end
        16'he072: begin
            // Scancode for down arrow key
            down = 1;
        end
        16'he074: begin
            // Scancode for right arrow key
            right = 1;
        end
        16'he075: begin
            // Scancode for up arrow key
            up = 1;
        end
        // Step 4: Default case already handled by initial assignments
    endcase
end

endmodule