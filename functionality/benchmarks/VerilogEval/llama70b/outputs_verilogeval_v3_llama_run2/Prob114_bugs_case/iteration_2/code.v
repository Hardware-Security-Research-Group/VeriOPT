// Step 1: Define the module interface
module TopModule (
    input [7:0] code, // 8-bit input code
    output reg [3:0] out, // 4-bit output // Fix: Declare out as a reg instead of wire
    output reg valid // 1-bit valid output // Fix: Declare valid as a reg instead of wire
);

// Step 2: Define the scancode mapping
parameter SC_0 = 8'h45; // scancode for key 0
parameter SC_1 = 8'h16; // scancode for key 1
parameter SC_2 = 8'h1e; // scancode for key 2
parameter SC_3 = 8'h26; // scancode for key 3
parameter SC_4 = 8'h25; // scancode for key 4
parameter SC_5 = 8'h2e; // scancode for key 5
parameter SC_6 = 8'h36; // scancode for key 6
parameter SC_7 = 8'h3d; // scancode for key 7
parameter SC_8 = 8'h3e; // scancode for key 8
parameter SC_9 = 8'h46; // scancode for key 9

parameter OUT_0 = 4'd0; // output value for key 0
parameter OUT_1 = 4'd1; // output value for key 1
parameter OUT_2 = 4'd2; // output value for key 2
parameter OUT_3 = 4'd3; // output value for key 3
parameter OUT_4 = 4'd4; // output value for key 4
parameter OUT_5 = 4'd5; // output value for key 5
parameter OUT_6 = 4'd6; // output value for key 6
parameter OUT_7 = 4'd7; // output value for key 7
parameter OUT_8 = 4'd8; // output value for key 8
parameter OUT_9 = 4'd9; // output value for key 9

// Step 3: Implement the scancode recognition logic
always @(*) begin
    // Initialize out and valid to 0
    out = 0;
    valid = 0;
    
    // Step 3: Compare the input code with the defined scancodes
    case (code)
        SC_0: begin // If the input code matches the scancode for key 0
            out = OUT_0; // Set the output to the corresponding value
            valid = 1; // Set valid to 1
        end
        SC_1: begin // If the input code matches the scancode for key 1
            out = OUT_1; // Set the output to the corresponding value
            valid = 1; // Set valid to 1
        end
        SC_2: begin // If the input code matches the scancode for key 2
            out = OUT_2; // Set the output to the corresponding value
            valid = 1; // Set valid to 1
        end
        SC_3: begin // If the input code matches the scancode for key 3
            out = OUT_3; // Set the output to the corresponding value
            valid = 1; // Set valid to 1
        end
        SC_4: begin // If the input code matches the scancode for key 4
            out = OUT_4; // Set the output to the corresponding value
            valid = 1; // Set valid to 1
        end
        SC_5: begin // If the input code matches the scancode for key 5
            out = OUT_5; // Set the output to the corresponding value
            valid = 1; // Set valid to 1
        end
        SC_6: begin // If the input code matches the scancode for key 6
            out = OUT_6; // Set the output to the corresponding value
            valid = 1; // Set valid to 1
        end
        SC_7: begin // If the input code matches the scancode for key 7
            out = OUT_7; // Set the output to the corresponding value
            valid = 1; // Set valid to 1
        end
        SC_8: begin // If the input code matches the scancode for key 8
            out = OUT_8; // Set the output to the corresponding value
            valid = 1; // Set valid to 1
        end
        SC_9: begin // If the input code matches the scancode for key 9
            out = OUT_9; // Set the output to the corresponding value
            valid = 1; // Set valid to 1
        end
        default: begin // If the input code does not match any scancode
            out = 0; // Set the output to 0
            valid = 0; // Set valid to 0
        end
    endcase
end

endmodule