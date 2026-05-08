module TopModule (
    input clk,
    input enable,
    input S,
    input A,
    input B,
    input C,
    output reg Z
);

    // Step 1: Declare an 8-bit register Q to hold the state of the shift register
    reg [7:0] Q;

    // Step 2: Shift Logic on the positive edge of clk
    always @(posedge clk) begin
        if (enable) begin
            // Step 3: Store the shifted bits
            Q[7] <= Q[6];
            Q[6] <= Q[5];
            Q[5] <= Q[4];
            Q[4] <= Q[3];
            Q[3] <= Q[2];
            Q[2] <= Q[1];
            Q[1] <= Q[0];
            Q[0] <= S; // Load the input S into Q[0]
        end
    end

    // Step 4: Generate 3-bit select signal from inputs A, B, and C
    wire [2:0] select;
    assign select = {A, B, C};

    // Step 5: 8-to-1 Multiplexer Logic to determine output Z
    always @(*) begin
        case (select)
            3'b000: Z = Q[0]; // When ABC is 000
            3'b001: Z = Q[1]; // When ABC is 001
            3'b010: Z = Q[2]; // When ABC is 010
            3'b011: Z = Q[3]; // When ABC is 011
            3'b100: Z = Q[4]; // When ABC is 100
            3'b101: Z = Q[5]; // When ABC is 101
            3'b110: Z = Q[6]; // When ABC is 110
            3'b111: Z = Q[7]; // When ABC is 111
            default: Z = 1'b0; // Default case (should not occur)
        endcase
    end

endmodule