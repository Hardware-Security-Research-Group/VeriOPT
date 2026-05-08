module TopModule (
    input [15:0] scancode,  // Declare 16-bit input for scancode
    output reg left,        // Declare output for left arrow key
    output reg down,        // Declare output for down arrow key
    output reg right,       // Declare output for right arrow key
    output reg up           // Declare output for up arrow key
);

// Step 2: Internal Logic for Scancode Detection
always @(*) begin
    case (scancode)
        16'he06b: begin
            // Scancode for left arrow key
            left = 1'b1;
            down = 1'b0;
            right = 1'b0;
            up = 1'b0;
        end
        16'he072: begin
            // Scancode for down arrow key
            left = 1'b0;
            down = 1'b1;
            right = 1'b0;
            up = 1'b0;
        end
        16'he074: begin
            // Scancode for right arrow key
            left = 1'b0;
            down = 1'b0;
            right = 1'b1;
            up = 1'b0;
        end
        16'he075: begin
            // Scancode for up arrow key
            left = 1'b0;
            down = 1'b0;
            right = 1'b0;
            up = 1'b1;
        end
        default: begin
            // Step 3: Default case, no arrow key pressed
            left = 1'b0;
            down = 1'b0;
            right = 1'b0;
            up = 1'b0;
        end
    endcase
end

endmodule