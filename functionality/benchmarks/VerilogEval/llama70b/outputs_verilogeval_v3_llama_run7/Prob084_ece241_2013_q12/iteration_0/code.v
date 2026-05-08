// Step 1: Define the Module Interface
module TopModule(
    input  clk, // clock signal
    input  enable, // enable signal
    input  S, // shift register input
    input  A, // address bit 0
    input  B, // address bit 1
    input  C, // address bit 2
    output reg Z // output signal
);

// Step 2: Implement the 8-bit Shift Register
reg [7:0] Q; // 8-bit shift register
always @(posedge clk) begin
    // Step 5: Define the Sequential Logic
    if (enable) begin
        // shift the shift register
        Q[7:1] <= Q[6:0];
        Q[0] <= S;
    end
end

// Step 3: Implement the Multiplexer Logic
// use a case statement to select one of the 8 bits from the shift register
always @(*) begin
    case ({C, B, A})
        3'b000: Z <= Q[0];
        3'b001: Z <= Q[1];
        3'b010: Z <= Q[2];
        3'b011: Z <= Q[3];
        3'b100: Z <= Q[4];
        3'b101: Z <= Q[5];
        3'b110: Z <= Q[6];
        3'b111: Z <= Q[7];
        default: Z <= 1'bx;
    endcase
end

// Step 4: Connect the Shift Register and Multiplexer
// already done in the above steps

// Step 6: Implement the Module
// already done in the above steps

endmodule