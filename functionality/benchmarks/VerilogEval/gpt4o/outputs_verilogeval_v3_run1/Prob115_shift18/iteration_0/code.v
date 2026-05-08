module TopModule (
    input clk,
    input load,
    input ena,
    input [1:0] amount,
    input [63:0] data,
    output reg [63:0] q
);

// Step 2: Declare internal register to hold the current value of the shift register
reg [63:0] shift_reg;

// Step 3: Handle Reset and Load Logic
always @(posedge clk) begin
    if (load) begin
        // If load is high, load data into shift_reg
        shift_reg <= data;
    end else if (ena) begin
        // Step 4: Implement Shift Logic
        case (amount)
            2'b00: begin
                // Left Shift by 1 Bit
                shift_reg <= shift_reg << 1;
            end
            2'b01: begin
                // Left Shift by 8 Bits
                shift_reg <= shift_reg << 8;
            end
            2'b10: begin
                // Right Shift by 1 Bit (Arithmetic)
                shift_reg <= shift_reg >>> 1;
            end
            2'b11: begin
                // Right Shift by 8 Bits (Arithmetic)
                shift_reg <= shift_reg >>> 8;
            end
            default: begin
                // Default case to ensure proper synthesis
                shift_reg <= shift_reg;
            end
        endcase
    end
end

// Step 5: Output Assignment
// Continuously assign the value of shift_reg to the output q
assign q = shift_reg;

endmodule