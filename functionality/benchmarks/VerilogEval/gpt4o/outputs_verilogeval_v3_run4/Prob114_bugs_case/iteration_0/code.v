module TopModule(
    input [7:0] code,  // 8-bit input representing the scancode
    output reg [3:0] out, // 4-bit output representing the decoded number
    output reg valid // 1-bit output indicating if the scancode is valid
);

// Step 2: Define Parameters
// Define scancode values for numbers 0 through 9
localparam [7:0] SCANCODES [0:9] = {
    8'h45, // Scancode for 0
    8'h16, // Scancode for 1
    8'h1e, // Scancode for 2
    8'h26, // Scancode for 3
    8'h25, // Scancode for 4
    8'h2e, // Scancode for 5
    8'h36, // Scancode for 6
    8'h3d, // Scancode for 7
    8'h3e, // Scancode for 8
    8'h46  // Scancode for 9
};

// Step 3: Logic for Scancode Recognition
// Use an always block to decode the input code
always @(*) begin
    // Default outputs for non-matching scancodes
    out = 4'd0;
    valid = 1'b0;

    // Check the input code against the predefined scancodes
    case (code)
        SCANCODES[0]: begin
            out = 4'd0;
            valid = 1'b1;
        end
        SCANCODES[1]: begin
            out = 4'd1;
            valid = 1'b1;
        end
        SCANCODES[2]: begin
            out = 4'd2;
            valid = 1'b1;
        end
        SCANCODES[3]: begin
            out = 4'd3;
            valid = 1'b1;
        end
        SCANCODES[4]: begin
            out = 4'd4;
            valid = 1'b1;
        end
        SCANCODES[5]: begin
            out = 4'd5;
            valid = 1'b1;
        end
        SCANCODES[6]: begin
            out = 4'd6;
            valid = 1'b1;
        end
        SCANCODES[7]: begin
            out = 4'd7;
            valid = 1'b1;
        end
        SCANCODES[8]: begin
            out = 4'd8;
            valid = 1'b1;
        end
        SCANCODES[9]: begin
            out = 4'd9;
            valid = 1'b1;
        end
        default: begin
            // Already set to default values
        end
    endcase
end

endmodule