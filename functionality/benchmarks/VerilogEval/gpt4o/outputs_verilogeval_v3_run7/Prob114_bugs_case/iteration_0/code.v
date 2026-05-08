// Define the TopModule as specified in the problem statement
module TopModule (
    input [7:0] code,      // 8-bit input code
    output reg [3:0] out,  // 4-bit output indicating the detected key
    output reg valid       // 1-bit output indicating if the input is valid
);

// Step 2: Define parameters for recognized scancodes
localparam [7:0]
    SC_0 = 8'h45,
    SC_1 = 8'h16,
    SC_2 = 8'h1E,
    SC_3 = 8'h26,
    SC_4 = 8'h25,
    SC_5 = 8'h2E,
    SC_6 = 8'h36,
    SC_7 = 8'h3D,
    SC_8 = 8'h3E,
    SC_9 = 8'h46;

// Step 3: Implement the always block to check the code input
always @(*) begin
    // Default values for out and valid
    out = 4'b0000;    // Step 5a: Default output is 0
    valid = 1'b0;     // Step 5b: Default valid is 0

    // Step 3b: Use a case statement to compare the input code
    case (code)
        SC_0: begin
            out = 4'd0;   // Step 4a: Set out to 0
            valid = 1'b1; // Step 4b: Set valid to 1
        end
        SC_1: begin
            out = 4'd1;   // Step 4a: Set out to 1
            valid = 1'b1; // Step 4b: Set valid to 1
        end
        SC_2: begin
            out = 4'd2;   // Step 4a: Set out to 2
            valid = 1'b1; // Step 4b: Set valid to 1
        end
        SC_3: begin
            out = 4'd3;   // Step 4a: Set out to 3
            valid = 1'b1; // Step 4b: Set valid to 1
        end
        SC_4: begin
            out = 4'd4;   // Step 4a: Set out to 4
            valid = 1'b1; // Step 4b: Set valid to 1
        end
        SC_5: begin
            out = 4'd5;   // Step 4a: Set out to 5
            valid = 1'b1; // Step 4b: Set valid to 1
        end
        SC_6: begin
            out = 4'd6;   // Step 4a: Set out to 6
            valid = 1'b1; // Step 4b: Set valid to 1
        end
        SC_7: begin
            out = 4'd7;   // Step 4a: Set out to 7
            valid = 1'b1; // Step 4b: Set valid to 1
        end
        SC_8: begin
            out = 4'd8;   // Step 4a: Set out to 8
            valid = 1'b1; // Step 4b: Set valid to 1
        end
        SC_9: begin
            out = 4'd9;   // Step 4a: Set out to 9
            valid = 1'b1; // Step 4b: Set valid to 1
        end
        default: begin
            // Step 5: If no match, maintain default values of out and valid
            out = 4'b0000;
            valid = 1'b0;
        end
    endcase
end

endmodule