module TopModule(
    input [7:0] code, // Step 1: Define the module interface
    output [3:0] out, // Step 1: Define the module interface
    output valid // Step 1: Define the module interface
);

// Step 2: Define the scancode mapping
reg [3:0] key_value; // variable to store the key value
reg valid_temp; // temporary variable to store the valid signal

// Step 3: Implement the scancode recognition logic
always @(code) begin // always block to recognize the scancodes
    case (code) // case statement to recognize the scancodes
        8'h45: begin // scancode for key 0
            key_value = 4'd0; // set the key value to 0
            valid_temp = 1'b1; // set the valid signal to 1
        end
        8'h16: begin // scancode for key 1
            key_value = 4'd1; // set the key value to 1
            valid_temp = 1'b1; // set the valid signal to 1
        end
        8'h1e: begin // scancode for key 2
            key_value = 4'd2; // set the key value to 2
            valid_temp = 1'b1; // set the valid signal to 1
        end
        8'h26: begin // scancode for key 3
            key_value = 4'd3; // set the key value to 3
            valid_temp = 1'b1; // set the valid signal to 1
        end
        8'h25: begin // scancode for key 4
            key_value = 4'd4; // set the key value to 4
            valid_temp = 1'b1; // set the valid signal to 1
        end
        8'h2e: begin // scancode for key 5
            key_value = 4'd5; // set the key value to 5
            valid_temp = 1'b1; // set the valid signal to 1
        end
        8'h36: begin // scancode for key 6
            key_value = 4'd6; // set the key value to 6
            valid_temp = 1'b1; // set the valid signal to 1
        end
        8'h3d: begin // scancode for key 7
            key_value = 4'd7; // set the key value to 7
            valid_temp = 1'b1; // set the valid signal to 1
        end
        8'h3e: begin // scancode for key 8
            key_value = 4'd8; // set the key value to 8
            valid_temp = 1'b1; // set the valid signal to 1
        end
        8'h46: begin // scancode for key 9
            key_value = 4'd9; // set the key value to 9
            valid_temp = 1'b1; // set the valid signal to 1
        end
        default: begin // default case for invalid scancodes
            key_value = 4'd0; // set the key value to 0
            valid_temp = 1'b0; // set the valid signal to 0
        end
    endcase
end

// Step 4: Handle invalid scancodes
// handled in the default case of the case statement

// Step 5: Implement the logic in Verilog
assign out = key_value; // assign the key value to the output
assign valid = valid_temp; // assign the valid signal to the output

endmodule