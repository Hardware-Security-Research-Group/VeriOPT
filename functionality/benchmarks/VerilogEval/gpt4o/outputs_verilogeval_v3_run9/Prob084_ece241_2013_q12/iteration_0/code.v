module TopModule (
    input clk,
    input enable,
    input S,
    input A,
    input B,
    input C,
    output reg Z
);

// Step 1: Define Registers
// 8-bit register for the shift register
reg [7:0] Q;

// Step 2: Implement the Shift Register
always @(posedge clk) begin
    if (enable) begin
        // Shift operation: MSB is shifted in first
        Q[0] <= S;        // Assign S to Q[0]
        Q[1] <= Q[0];     // Shift Q[0] to Q[1]
        Q[2] <= Q[1];     // Shift Q[1] to Q[2]
        Q[3] <= Q[2];     // Shift Q[2] to Q[3]
        Q[4] <= Q[3];     // Shift Q[3] to Q[4]
        Q[5] <= Q[4];     // Shift Q[4] to Q[5]
        Q[6] <= Q[5];     // Shift Q[5] to Q[6]
        Q[7] <= Q[6];     // Shift Q[6] to Q[7]
    end
end

// Step 3: Implement the Multiplexer Logic
wire [2:0] mux_select;
assign mux_select = {A, B, C}; // Concatenate A, B, and C to form the select line

always @(*) begin
    case (mux_select)
        3'b000: Z = Q[0]; // If ABC is 000, Z = Q[0]
        3'b001: Z = Q[1]; // If ABC is 001, Z = Q[1]
        3'b010: Z = Q[2]; // If ABC is 010, Z = Q[2]
        3'b011: Z = Q[3]; // If ABC is 011, Z = Q[3]
        3'b100: Z = Q[4]; // If ABC is 100, Z = Q[4]
        3'b101: Z = Q[5]; // If ABC is 101, Z = Q[5]
        3'b110: Z = Q[6]; // If ABC is 110, Z = Q[6]
        3'b111: Z = Q[7]; // If ABC is 111, Z = Q[7]
        default: Z = 1'b0; // Default case to handle unexpected values
    endcase
end

endmodule