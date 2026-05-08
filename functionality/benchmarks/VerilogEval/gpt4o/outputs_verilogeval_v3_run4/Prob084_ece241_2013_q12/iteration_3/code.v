module TopModule (
    input clk,
    input reset,  // Adding a reset signal for proper initialization
    input enable,
    input S,
    input A,
    input B,
    input C,
    output reg Z
);

    // Registers and Wires Declaration
    reg [7:0] Q; // 8-bit shift register
    wire [2:0] select; // 3-bit wire for ABC input combination

    // Assign the combination of A, B, C to select wire
    assign select = {A, B, C};

    // Step 1: Reset and Initialize Shift Register
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            Q <= 8'b0; // Initialize shift register to 0 on reset
        end else if (enable) begin
            // Shift the input S into the shift register Q
            Q <= {S, Q[7:1]};
        end
        // If enable is not high, do not shift, retain the current state
    end

    // Step 3: Multiplexer Logic
    always @(*) begin
        case (select)
            3'b000: Z = Q[0];
            3'b001: Z = Q[1];
            3'b010: Z = Q[2];
            3'b011: Z = Q[3];
            3'b100: Z = Q[4];
            3'b101: Z = Q[5];
            3'b110: Z = Q[6];
            3'b111: Z = Q[7];
            default: Z = 1'b0; // Default case if select is outside intended range
        endcase
    end

endmodule