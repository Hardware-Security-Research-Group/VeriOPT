module TopModule (
    input [7:0] code,       // 8-bit input representing the keyboard scancode
    output reg [3:0] out,   // 4-bit output indicating the detected key value
    output reg valid        // 1-bit output indicating if a valid key was detected
);

    // Step 2: Define local parameters for each recognized scancode
    localparam CODE_0 = 8'h45;
    localparam CODE_1 = 8'h16;
    localparam CODE_2 = 8'h1e;
    localparam CODE_3 = 8'h26;
    localparam CODE_4 = 8'h25;
    localparam CODE_5 = 8'h2e;
    localparam CODE_6 = 8'h36;
    localparam CODE_7 = 8'h3d;
    localparam CODE_8 = 8'h3e;
    localparam CODE_9 = 8'h46;

    // Step 3: Implement combinational logic to map input code to out and valid signals
    always @(*) begin
        case (code)
            CODE_0: begin
                out = 4'b0000; // Key 0 detected
                valid = 1'b1;
            end
            CODE_1: begin
                out = 4'b0001; // Key 1 detected
                valid = 1'b1;
            end
            CODE_2: begin
                out = 4'b0010; // Key 2 detected
                valid = 1'b1;
            end
            CODE_3: begin
                out = 4'b0011; // Key 3 detected
                valid = 1'b1;
            end
            CODE_4: begin
                out = 4'b0100; // Key 4 detected
                valid = 1'b1;
            end
            CODE_5: begin
                out = 4'b0101; // Key 5 detected
                valid = 1'b1;
            end
            CODE_6: begin
                out = 4'b0110; // Key 6 detected
                valid = 1'b1;
            end
            CODE_7: begin
                out = 4'b0111; // Key 7 detected
                valid = 1'b1;
            end
            CODE_8: begin
                out = 4'b1000; // Key 8 detected
                valid = 1'b1;
            end
            CODE_9: begin
                out = 4'b1001; // Key 9 detected
                valid = 1'b1;
            end
            default: begin
                out = 4'b0000; // No valid key detected
                valid = 1'b0;
            end
        endcase
    end

    // Step 4: Outputs are directly assigned from the always block

endmodule