module TopModule (
    input [7:0] code,     // 8-bit input for keyboard scancode
    output reg [3:0] out, // 4-bit output representing the decoded number
    output reg valid      // 1-bit output indicating valid input
);

// Step 3: Output Logic - Combinational logic to decode scancode
always @(*) begin
    case (code)
        8'h45: begin
            out = 4'd0;   // Scancode for '0'
            valid = 1'b1; // Valid key detected
        end
        8'h16: begin
            out = 4'd1;   // Scancode for '1'
            valid = 1'b1; // Valid key detected
        end
        8'h1e: begin
            out = 4'd2;   // Scancode for '2'
            valid = 1'b1; // Valid key detected
        end
        8'h26: begin
            out = 4'd3;   // Scancode for '3'
            valid = 1'b1; // Valid key detected
        end
        8'h25: begin
            out = 4'd4;   // Scancode for '4'
            valid = 1'b1; // Valid key detected
        end
        8'h2e: begin
            out = 4'd5;   // Scancode for '5'
            valid = 1'b1; // Valid key detected
        end
        8'h36: begin
            out = 4'd6;   // Scancode for '6'
            valid = 1'b1; // Valid key detected
        end
        8'h3d: begin
            out = 4'd7;   // Scancode for '7'
            valid = 1'b1; // Valid key detected
        end
        8'h3e: begin
            out = 4'd8;   // Scancode for '8'
            valid = 1'b1; // Valid key detected
        end
        8'h46: begin
            out = 4'd9;   // Scancode for '9'
            valid = 1'b1; // Valid key detected
        end
        default: begin
            out = 4'd0;   // Default output for invalid scancode
            valid = 1'b0; // Invalid key detected
        end
    endcase
end

endmodule