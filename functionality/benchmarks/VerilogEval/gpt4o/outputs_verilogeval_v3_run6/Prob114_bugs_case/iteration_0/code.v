module TopModule (
    input [7:0] code,   // 8-bit input for keyboard scancode
    output reg [3:0] out,   // 4-bit output for numerical value
    output reg valid   // 1-bit output to indicate valid scancode
);

// Step 2: Combinational logic for scancode recognition
always @(*) begin
    case (code)
        8'h45: begin
            out = 4'b0000;  // Output 0 for scancode 8'h45
            valid = 1;      // Set valid to 1
        end
        8'h16: begin
            out = 4'b0001;  // Output 1 for scancode 8'h16
            valid = 1;      // Set valid to 1
        end
        8'h1e: begin
            out = 4'b0010;  // Output 2 for scancode 8'h1e
            valid = 1;      // Set valid to 1
        end
        8'h26: begin
            out = 4'b0011;  // Output 3 for scancode 8'h26
            valid = 1;      // Set valid to 1
        end
        8'h25: begin
            out = 4'b0100;  // Output 4 for scancode 8'h25
            valid = 1;      // Set valid to 1
        end
        8'h2e: begin
            out = 4'b0101;  // Output 5 for scancode 8'h2e
            valid = 1;      // Set valid to 1
        end
        8'h36: begin
            out = 4'b0110;  // Output 6 for scancode 8'h36
            valid = 1;      // Set valid to 1
        end
        8'h3d: begin
            out = 4'b0111;  // Output 7 for scancode 8'h3d
            valid = 1;      // Set valid to 1
        end
        8'h3e: begin
            out = 4'b1000;  // Output 8 for scancode 8'h3e
            valid = 1;      // Set valid to 1
        end
        8'h46: begin
            out = 4'b1001;  // Output 9 for scancode 8'h46
            valid = 1;      // Set valid to 1
        end
        default: begin
            out = 4'b0000;  // Default output 0
            valid = 0;      // Set valid to 0
        end
    endcase
end

endmodule