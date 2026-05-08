module TopModule (
    input clk,
    input load,
    input ena,
    input [1:0] amount,
    input [63:0] data,
    output reg [63:0] q
);

// Declare internal register to hold the current value of the shift register
reg [63:0] shift_reg;

// Handle Reset and Load Logic
always @(posedge clk) begin
    if (load) begin
        // Fix: Load data into shift_reg when load is high
        shift_reg <= data;
    end else if (ena) begin
        // Fix: Implement Shift Logic only when ena is high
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
                // Fix: Right Shift by 1 Bit (Arithmetic) using signed shift for correct sign extension
                shift_reg <= $signed(shift_reg) >>> 1;
            end
            2'b11: begin
                // Fix: Right Shift by 8 Bits (Arithmetic) using signed shift for correct sign extension
                shift_reg <= $signed(shift_reg) >>> 8;
            end
            default: begin
                // Default case to ensure proper synthesis
                shift_reg <= shift_reg;
            end
        endcase
    end
end

// Output Assignment
// Fix: Continuously assign the value of shift_reg to the output q
assign q = shift_reg;

endmodule