module TopModule(
    input  clk,
    input  load,
    input  ena,
    input [1:0] amount,
    input [63:0] data,
    output [63:0] q
);

// Step 1: Module Declaration
// The module 'TopModule' is declared with the specified input and output ports.

// Step 2: Signal and Variable Declaration
reg [63:0] q_reg; // 64-bit register to store the contents of the shifter

// Step 3: Load Logic
// Implement the load logic: when 'load' is high, load 'data' into 'q' on the rising edge of 'clk'.
always @(posedge clk) begin
    // Step 3: Load Logic
    if (load) begin
        // Load 'data' into 'q' when 'load' is high
        q_reg <= data;
    end else if (ena) begin
        // Step 4: Shift Logic
        // Implement the shift logic: when 'ena' is high, shift 'q' based on the value of 'amount'.
        case (amount)
            2'b00: begin
                // Shift 'q' left by 1 bit
                // Fix: Removed magic numbers and used a more straightforward approach
                q_reg <= {q_reg[62:0], 1'b0};
            end
            2'b01: begin
                // Shift 'q' left by 8 bits
                // Fix: Removed magic numbers and used a more straightforward approach
                q_reg <= {q_reg[55:0], 8'b0};
            end
            2'b10: begin
                // Shift 'q' right by 1 bit (arithmetic right shift)
                // Fix: Used a more straightforward approach to handle the sign bit
                q_reg <= {q_reg[63], q_reg[63:1]};
            end
            2'b11: begin
                // Shift 'q' right by 8 bits (arithmetic right shift)
                // Fix: Used a more straightforward approach to handle the sign bit
                // Fix: Changed the expression to fix the syntax error
                q_reg <= { {8{q_reg[63]}}, q_reg[55:0] };
            end
        endcase
    end
end

// Step 6: Output Assignment
// Assign the final value of 'q' to the output 'q'.
assign q = q_reg;

endmodule