module TopModule(
    input [7:0] code,      // 8-bit input representing the scancode
    output reg [3:0] out,  // 4-bit output representing the decoded number
    output reg valid       // 1-bit output indicating if the scancode is valid
);

// Step 2: Define Parameters - Fix: Use individual localparams for each scancode
localparam [7:0] SCANCODE_0 = 8'h45; // Scancode for 0
localparam [7:0] SCANCODE_1 = 8'h16; // Scancode for 1
localparam [7:0] SCANCODE_2 = 8'h1e; // Scancode for 2
localparam [7:0] SCANCODE_3 = 8'h26; // Scancode for 3
localparam [7:0] SCANCODE_4 = 8'h25; // Scancode for 4
localparam [7:0] SCANCODE_5 = 8'h2e; // Scancode for 5
localparam [7:0] SCANCODE_6 = 8'h36; // Scancode for 6
localparam [7:0] SCANCODE_7 = 8'h3d; // Scancode for 7
localparam [7:0] SCANCODE_8 = 8'h3e; // Scancode for 8
localparam [7:0] SCANCODE_9 = 8'h46; // Scancode for 9

// Step 3: Logic for Scancode Recognition
// Use an always block to decode the input code
always @(*) begin
    // Default outputs for non-matching scancodes
    out = 4'd0;
    valid = 1'b0;

    // Check the input code against the predefined scancodes
    case (code)
        SCANCODE_0: begin
            out = 4'd0;
            valid = 1'b1;
        end
        SCANCODE_1: begin
            out = 4'd1;
            valid = 1'b1;
        end
        SCANCODE_2: begin
            out = 4'd2;
            valid = 1'b1;
        end
        SCANCODE_3: begin
            out = 4'd3;
            valid = 1'b1;
        end
        SCANCODE_4: begin
            out = 4'd4;
            valid = 1'b1;
        end
        SCANCODE_5: begin
            out = 4'd5;
            valid = 1'b1;
        end
        SCANCODE_6: begin
            out = 4'd6;
            valid = 1'b1;
        end
        SCANCODE_7: begin
            out = 4'd7;
            valid = 1'b1;
        end
        SCANCODE_8: begin
            out = 4'd8;
            valid = 1'b1;
        end
        SCANCODE_9: begin
            out = 4'd9;
            valid = 1'b1;
        end
        default: begin
            // Already set to default values
        end
    endcase
end

endmodule