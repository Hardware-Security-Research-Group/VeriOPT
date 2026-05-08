module TopModule (
    input clk,
    input enable,
    input S,
    input A,
    input B,
    input C,
    output reg Z
);

    // Step 2: Declare Registers
    reg [7:0] Q;  // 8-bit shift register

    // Step 3: Implement the Shift Register Logic
    always @(posedge clk) begin
        if (enable) begin
            // Shift logic when enable is high
            Q[0] <= S;         // Load input S into Q[0]
            Q[1] <= Q[0];      // Shift Q[0] to Q[1]
            Q[2] <= Q[1];      // Shift Q[1] to Q[2]
            Q[3] <= Q[2];      // Shift Q[2] to Q[3]
            Q[4] <= Q[3];      // Shift Q[3] to Q[4]
            Q[5] <= Q[4];      // Shift Q[4] to Q[5]
            Q[6] <= Q[5];      // Shift Q[5] to Q[6]
            Q[7] <= Q[6];      // Shift Q[6] to Q[7]
        end
    end

    // Step 4: Implement the Multiplexer Logic
    always @(*) begin
        case ({A, B, C})  // Concatenate A, B, C to form a 3-bit selector
            3'b000: Z = Q[0];
            3'b001: Z = Q[1];
            3'b010: Z = Q[2];
            3'b011: Z = Q[3];
            3'b100: Z = Q[4];
            3'b101: Z = Q[5];
            3'b110: Z = Q[6];
            3'b111: Z = Q[7];
            default: Z = 1'b0;  // Default case which shouldn't occur
        endcase
    end

endmodule