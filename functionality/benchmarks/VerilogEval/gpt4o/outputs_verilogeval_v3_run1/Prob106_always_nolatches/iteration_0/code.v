module TopModule (
    input [15:0] scancode,  // 16-bit input for scancode
    output reg left,        // Output for left arrow key
    output reg down,        // Output for down arrow key
    output reg right,       // Output for right arrow key
    output reg up           // Output for up arrow key
);

    // Implementation Step 2: Internal Logic for Scancode Detection
    always @(*) begin
        // Implementation Step 3: Output Assignment
        case (scancode)
            16'he06b: begin  // Scancode for left arrow
                left = 1;
                down = 0;
                right = 0;
                up = 0;
            end
            16'he072: begin  // Scancode for down arrow
                left = 0;
                down = 1;
                right = 0;
                up = 0;
            end
            16'he074: begin  // Scancode for right arrow
                left = 0;
                down = 0;
                right = 1;
                up = 0;
            end
            16'he075: begin  // Scancode for up arrow
                left = 0;
                down = 0;
                right = 0;
                up = 1;
            end
            default: begin  // Default case for unrecognized scancodes
                left = 0;
                down = 0;
                right = 0;
                up = 0;
            end
        endcase
    end

endmodule