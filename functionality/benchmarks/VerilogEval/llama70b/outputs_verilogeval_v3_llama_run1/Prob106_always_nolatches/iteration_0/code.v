// Step 1: Declare the module
module TopModule(
    input [15:0] scancode, // 16-bit input scancode
    output left,          // output signal for left arrow
    output down,          // output signal for down arrow
    output right,         // output signal for right arrow
    output up             // output signal for up arrow
);

// Step 2: Define the scancodes
parameter LEFT_SCANCODE = 16'he06b;  // scancode for left arrow
parameter DOWN_SCANCODE = 16'he072;  // scancode for down arrow
parameter RIGHT_SCANCODE = 16'he074;  // scancode for right arrow
parameter UP_SCANCODE = 16'he075;     // scancode for up arrow

// Step 3: Implement the scancode recognition
// Step 4: Assign output signals
// Step 5: Default output assignment
always @(*) begin
    // Default output assignment: assign all output signals to 0
    left = 1'b0;  
    down = 1'b0;  
    right = 1'b0;  
    up = 1'b0;    

    // Implement the scancode recognition
    case (scancode)
        LEFT_SCANCODE: begin
            // Assign output signal for left arrow
            left = 1'b1;
        end
        DOWN_SCANCODE: begin
            // Assign output signal for down arrow
            down = 1'b1;
        end
        RIGHT_SCANCODE: begin
            // Assign output signal for right arrow
            right = 1'b1;
        end
        UP_SCANCODE: begin
            // Assign output signal for up arrow
            up = 1'b1;
        end
        default: begin
            // Do nothing for other scancodes
        end
    endcase
end

endmodule