module TopModule (
    input [7:0] code,  // 8-bit input for keyboard scancode
    output reg [3:0] out,  // 4-bit output for recognized key
    output reg valid  // 1-bit output to indicate valid scancode
);

// Step 2: Define the Logic for Scancode Recognition
always @(*) begin
    // Step 5: Default Values
    out = 4'b0000;  // Default output value
    valid = 1'b0;   // Default valid signal

    // Step 3: Map Scancodes to Outputs with a case statement
    case (code)
        8'h45: begin
            out = 4'b0000;  // 0
            valid = 1'b1;
        end
        8'h16: begin
            out = 4'b0001;  // 1
            valid = 1'b1;
        end
        8'h1E: begin
            out = 4'b0010;  // 2
            valid = 1'b1;
        end
        8'h26: begin
            out = 4'b0011;  // 3
            valid = 1'b1;
        end
        8'h25: begin
            out = 4'b0100;  // 4
            valid = 1'b1;
        end
        8'h2E: begin
            out = 4'b0101;  // 5
            valid = 1'b1;
        end
        8'h36: begin
            out = 4'b0110;  // 6
            valid = 1'b1;
        end
        8'h3D: begin
            out = 4'b0111;  // 7
            valid = 1'b1;
        end
        8'h3E: begin
            out = 4'b1000;  // 8
            valid = 1'b1;
        end
        8'h46: begin
            out = 4'b1001;  // 9
            valid = 1'b1;
        end
        default: begin
            // Step 4: Set the Valid Output
            // No valid scancode detected, retain default values
            out = 4'b0000;
            valid = 1'b0;
        end
    endcase
end

endmodule