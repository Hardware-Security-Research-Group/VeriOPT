module TopModule (
    input [15:0] scancode,  // 16-bit input representing the scancode
    output reg left,        // Output for left arrow key
    output reg down,        // Output for down arrow key
    output reg right,       // Output for right arrow key
    output reg up           // Output for up arrow key
);

    // Step 2: Output Logic Implementation
    // Use a case statement to check the scancode and set the corresponding output
    always @(*) begin
        // Initialize all outputs to 0
        left = 0;
        down = 0;
        right = 0;
        up = 0;

        // Step 3: Scancode Comparison and Step 4: Output Assignment
        case (scancode)
            16'he06b: left = 1;   // If scancode is 16'he06b, set left to 1
            16'he072: down = 1;   // If scancode is 16'he072, set down to 1
            16'he074: right = 1;  // If scancode is 16'he074, set right to 1
            16'he075: up = 1;     // If scancode is 16'he075, set up to 1
            default: begin
                // Step 5: Default Case
                // If scancode does not match, keep all outputs as 0
            end
        endcase
    end

endmodule