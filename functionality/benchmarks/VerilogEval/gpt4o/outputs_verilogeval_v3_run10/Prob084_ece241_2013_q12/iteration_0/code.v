module TopModule(
    input clk,
    input enable,
    input S,
    input A,
    input B,
    input C,
    output reg Z
);

    // Step 2: Implement the 8-bit Shift Register
    // Register array Q to hold the 8-bit data
    reg [7:0] Q;

    // Always block triggered on the positive edge of the clock
    always @(posedge clk) begin
        // If enable is high, shift the bits
        if (enable) begin
            Q[7:1] <= Q[6:0];  // Shift operation
            Q[0] <= S;         // Assign the input S to Q[0]
        end
    end

    // Step 3: Implement the 8-to-1 Multiplexer
    // Using a case statement to create the multiplexer logic
    always @(*) begin
        case ({A, B, C})
            3'b000: Z = Q[0];  // ABC = 000, Z = Q[0]
            3'b001: Z = Q[1];  // ABC = 001, Z = Q[1]
            3'b010: Z = Q[2];  // ABC = 010, Z = Q[2]
            3'b011: Z = Q[3];  // ABC = 011, Z = Q[3]
            3'b100: Z = Q[4];  // ABC = 100, Z = Q[4]
            3'b101: Z = Q[5];  // ABC = 101, Z = Q[5]
            3'b110: Z = Q[6];  // ABC = 110, Z = Q[6]
            3'b111: Z = Q[7];  // ABC = 111, Z = Q[7]
            default: Z = 1'b0; // Default case to prevent latches
        endcase
    end

endmodule