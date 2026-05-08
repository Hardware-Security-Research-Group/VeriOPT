module TopModule(
    input clk,
    input enable,
    input S,
    input A,
    input B,
    input C,
    output reg Z
);

// Step 1: Declare the 8-bit shift register
reg [7:0] Q;

// Step 2: Shift Register Implementation
// Step 2a: Implement the always block for synchronous logic
always @(posedge clk) begin
    // Step 2b: Shift logic controlled by the enable signal
    if (enable) begin
        Q <= {Q[6:0], S}; // Shift right and input S into Q[0]
    end
end

// Step 3: Multiplexer Implementation
// Step 3a: Use A, B, C to select the appropriate output from Q
always @(*) begin
    case ({A, B, C})
        3'b000: Z = Q[0];
        3'b001: Z = Q[1];
        3'b010: Z = Q[2];
        3'b011: Z = Q[3];
        3'b100: Z = Q[4];
        3'b101: Z = Q[5];
        3'b110: Z = Q[6];
        3'b111: Z = Q[7];
        default: Z = 1'b0; // Default case to handle unexpected inputs
    endcase
end

endmodule