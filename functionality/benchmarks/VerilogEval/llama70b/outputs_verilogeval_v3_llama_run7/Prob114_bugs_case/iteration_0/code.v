module TopModule(
    input [7:0] code,
    output [3:0] out,
    output valid
);

// Step 1: Define the scancodes for keys 0 through 9
parameter scancode_0 = 8'h45;
parameter scancode_1 = 8'h16;
parameter scancode_2 = 8'h1e;
parameter scancode_3 = 8'h26;
parameter scancode_4 = 8'h25;
parameter scancode_5 = 8'h2e;
parameter scancode_6 = 8'h36;
parameter scancode_7 = 8'h3d;
parameter scancode_8 = 8'h3e;
parameter scancode_9 = 8'h46;

// Step 2: Create a case statement to match the input code with the scancodes
always @(*)
begin
    // Step 3: Set the valid signal based on the match
    // Step 4: Handle the default case (no match)
    case (code)
        // Step 2: Compare the 8-bit input code with the predefined scancodes
        scancode_0: begin
            // Step 3: Set the valid signal to 1
            valid = 1'b1;
            // Step 2: Assign the corresponding 4-bit output value (0-9) to the out signal
            out = 4'd0;
        end
        scancode_1: begin
            valid = 1'b1;
            out = 4'd1;
        end
        scancode_2: begin
            valid = 1'b1;
            out = 4'd2;
        end
        scancode_3: begin
            valid = 1'b1;
            out = 4'd3;
        end
        scancode_4: begin
            valid = 1'b1;
            out = 4'd4;
        end
        scancode_5: begin
            valid = 1'b1;
            out = 4'd5;
        end
        scancode_6: begin
            valid = 1'b1;
            out = 4'd6;
        end
        scancode_7: begin
            valid = 1'b1;
            out = 4'd7;
        end
        scancode_8: begin
            valid = 1'b1;
            out = 4'd8;
        end
        scancode_9: begin
            valid = 1'b1;
            out = 4'd9;
        end
        default: begin
            // Step 4: Handle the default case (no match)
            valid = 1'b0;
            out = 4'd0;
        end
    endcase
end

// Step 5: Implement the module logic
// The always block is used to implement the case statement and assign the output signals
endmodule