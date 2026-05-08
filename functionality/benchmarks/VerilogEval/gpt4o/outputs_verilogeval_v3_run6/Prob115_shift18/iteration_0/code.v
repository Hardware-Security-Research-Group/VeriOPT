module TopModule(
    input clk,
    input load,
    input ena,
    input [1:0] amount,
    input [63:0] data,
    output reg [63:0] q
);

// Step 2: Register Declaration
reg [63:0] q_reg;

// Step 5: Output Assignment
always @(posedge clk) begin
    // Step 4: Synchronous Load and Shift Logic
    if (load) begin
        // 4a: Load data into the shift register
        q_reg <= data;
    end else if (ena) begin
        // 4b: Perform shift operation based on amount
        case (amount)
            2'b00: q_reg <= q_reg << 1;  // 4b.i: Shift left by 1 bit
            2'b01: q_reg <= q_reg << 8;  // 4b.ii: Shift left by 8 bits
            2'b10: q_reg <= $signed(q_reg) >>> 1;  // 4b.iii: Arithmetic right shift by 1 bit
            2'b11: q_reg <= $signed(q_reg) >>> 8;  // 4b.iv: Arithmetic right shift by 8 bits
            default: q_reg <= q_reg;  // Default case to hold the current value
        endcase
    end
end

assign q = q_reg;

endmodule