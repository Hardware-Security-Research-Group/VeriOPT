module TopModule(
    input [7:0] code,      // 8-bit input for keyboard scancode
    output reg [3:0] out,  // 4-bit output to represent detected key
    output reg valid       // 1-bit output to indicate valid detection
);

// Implementation Step 2: Combinational Logic
always @(*) begin
    // Implementation Step 3: Case Statement to map scancode to key value
    case (code)
        8'h45: begin
            out = 4'd0;   // Map scancode 8'h45 to key 0
            valid = 1'b1; // Set valid signal for recognized scancode
        end
        8'h16: begin
            out = 4'd1;   // Map scancode 8'h16 to key 1
            valid = 1'b1;
        end
        8'h1e: begin
            out = 4'd2;   // Map scancode 8'h1e to key 2
            valid = 1'b1;
        end
        8'h26: begin
            out = 4'd3;   // Map scancode 8'h26 to key 3
            valid = 1'b1;
        end
        8'h25: begin
            out = 4'd4;   // Map scancode 8'h25 to key 4
            valid = 1'b1;
        end
        8'h2e: begin
            out = 4'd5;   // Map scancode 8'h2e to key 5
            valid = 1'b1;
        end
        8'h36: begin
            out = 4'd6;   // Map scancode 8'h36 to key 6
            valid = 1'b1;
        end
        8'h3d: begin
            out = 4'd7;   // Map scancode 8'h3d to key 7
            valid = 1'b1;
        end
        8'h3e: begin
            out = 4'd8;   // Map scancode 8'h3e to key 8
            valid = 1'b1;
        end
        8'h46: begin
            out = 4'd9;   // Map scancode 8'h46 to key 9
            valid = 1'b1;
        end
        default: begin
            // Implementation Step 4: Default case for unrecognized scancode
            out = 4'b0000; // Set output to 0 for unrecognized scancode
            valid = 1'b0;  // Set valid to 0 for unrecognized scancode
        end
    endcase
end

endmodule