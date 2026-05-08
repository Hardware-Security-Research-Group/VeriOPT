// Step 1: Define the module interface
module TopModule(
    // input port code as an 8-bit signal
    input [7:0] code,
    // output ports out as a 4-bit signal and valid as a 1-bit signal
    output reg [3:0] out,  // Fix: Declare out as reg instead of wire
    output reg valid  // Fix: Declare valid as reg instead of wire
);

// Step 2: Define the keyboard scancodes
parameter KEY_0 = 8'h45;
parameter KEY_1 = 8'h16;
parameter KEY_2 = 8'h1e;
parameter KEY_3 = 8'h26;
parameter KEY_4 = 8'h25;
parameter KEY_5 = 8'h2e;
parameter KEY_6 = 8'h36;
parameter KEY_7 = 8'h3d;
parameter KEY_8 = 8'h3e;
parameter KEY_9 = 8'h46;

// Step 3: Implement the recognition logic
always @(code) begin
    // Initialize valid to 0
    valid = 0;
    // Initialize out to 0
    out = 0;
    // Compare the input code with the defined scancodes
    case (code)
        KEY_0: begin
            // If a match is found, set the output out to the corresponding key value (0-9) and set valid to 1
            out = 4'd0;
            valid = 1'b1;
        end
        KEY_1: begin
            out = 4'd1;
            valid = 1'b1;
        end
        KEY_2: begin
            out = 4'd2;
            valid = 1'b1;
        end
        KEY_3: begin
            out = 4'd3;
            valid = 1'b1;
        end
        KEY_4: begin
            out = 4'd4;
            valid = 1'b1;
        end
        KEY_5: begin
            out = 4'd5;
            valid = 1'b1;
        end
        KEY_6: begin
            out = 4'd6;
            valid = 1'b1;
        end
        KEY_7: begin
            out = 4'd7;
            valid = 1'b1;
        end
        KEY_8: begin
            out = 4'd8;
            valid = 1'b1;
        end
        KEY_9: begin
            out = 4'd9;
            valid = 1'b1;
        end
        default: begin
            // If no match is found, set both out and valid to 0
            out = 4'd0;
            valid = 1'b0;
        end
    endcase
end

// Step 4: No explicit assignment needed, as the output values are assigned in the recognition logic
// Fix: Initialize out and valid to 0 to avoid undefined behavior
initial begin
    out = 4'd0;  // Fix: Initialize out to 0
    valid = 1'b0;  // Fix: Initialize valid to 0
end

endmodule