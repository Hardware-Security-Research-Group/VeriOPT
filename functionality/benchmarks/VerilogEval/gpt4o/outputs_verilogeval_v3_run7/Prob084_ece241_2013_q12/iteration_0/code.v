module TopModule (
    input clk,
    input enable,
    input S,
    input A,
    input B,
    input C,
    output reg Z
);

    // Step 2: Declare Internal Registers and Wires
    // Substep 2a: Declare an 8-bit register Q to act as the shift register
    reg [7:0] Q;

    // Step 3: Implement the 8-bit Shift Register
    // Substep 3a: Use an always block triggered on the positive edge of the clock
    always @(posedge clk) begin
        // Substep 3b: Check if the enable signal is high
        if (enable) begin
            // Substep 3c: Perform a shift operation on the register Q, shifting in the S input
            Q <= {Q[6:0], S};
        end
    end

    // Step 4: Implement the Multiplexer
    // Substep 4a: Use a combinational always block to implement the logic for the multiplexer
    always @(*) begin
        // Substep 4b: Based on the values of inputs A, B, and C, select the appropriate bit from the register Q
        case ({A, B, C})
            3'b000: Z = Q[0];
            3'b001: Z = Q[1];
            3'b010: Z = Q[2];
            3'b011: Z = Q[3];
            3'b100: Z = Q[4];
            3'b101: Z = Q[5];
            3'b110: Z = Q[6];
            3'b111: Z = Q[7];
            default: Z = 1'b0; // Default case to handle unexpected conditions
        endcase
    end

    // Step 5: Connect the Outputs
    // Substep 5a: Assign the output of the multiplexer to the output Z
    // This is handled within the always block above

endmodule