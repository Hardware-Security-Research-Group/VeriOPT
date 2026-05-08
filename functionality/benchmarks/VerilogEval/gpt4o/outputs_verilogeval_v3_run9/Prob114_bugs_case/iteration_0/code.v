module TopModule(
    input [7:0] code,    // 8-bit input for keyboard scancode
    output reg [3:0] out, // 4-bit output for detected key
    output reg valid      // 1-bit output to indicate valid detection
);

// Step 3: Implement combinational logic to decode the code input
always @(*) begin
    case (code)
        8'h45: begin
            out = 4'b0000; // If code is 8'h45, set out to 0
            valid = 1'b1;  // Set valid to 1
        end
        8'h16: begin
            out = 4'b0001; // If code is 8'h16, set out to 1
            valid = 1'b1;  // Set valid to 1
        end
        8'h1e: begin
            out = 4'b0010; // If code is 8'h1e, set out to 2
            valid = 1'b1;  // Set valid to 1
        end
        8'h26: begin
            out = 4'b0011; // If code is 8'h26, set out to 3
            valid = 1'b1;  // Set valid to 1
        end
        8'h25: begin
            out = 4'b0100; // If code is 8'h25, set out to 4
            valid = 1'b1;  // Set valid to 1
        end
        8'h2e: begin
            out = 4'b0101; // If code is 8'h2e, set out to 5
            valid = 1'b1;  // Set valid to 1
        end
        8'h36: begin
            out = 4'b0110; // If code is 8'h36, set out to 6
            valid = 1'b1;  // Set valid to 1
        end
        8'h3d: begin
            out = 4'b0111; // If code is 8'h3d, set out to 7
            valid = 1'b1;  // Set valid to 1
        end
        8'h3e: begin
            out = 4'b1000; // If code is 8'h3e, set out to 8
            valid = 1'b1;  // Set valid to 1
        end
        8'h46: begin
            out = 4'b1001; // If code is 8'h46, set out to 9
            valid = 1'b1;  // Set valid to 1
        end
        default: begin
            out = 4'b0000; // For any other code, set out to 0
            valid = 1'b0;  // Set valid to 0
        end
    endcase
end

endmodule