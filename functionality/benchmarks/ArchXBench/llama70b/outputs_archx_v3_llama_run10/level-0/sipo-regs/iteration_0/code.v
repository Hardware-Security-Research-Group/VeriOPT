// Module sipo_8bit: 8-bit Serial-In Parallel-Out (SIPO) Shift Register
module sipo_8bit(
    input clk,
    input rst,
    input sin,
    output [7:0] pout
);

// Implementation Step 2: Define the 8-bit shift register
reg [7:0] shift_reg;

// Implementation Step 3: Implement the serial-in shift logic
// Implementation Step 4: Implement the synchronous reset logic
// Implementation Step 6: Combine the logic into a single always block
always @(posedge clk or posedge rst) begin
    // Implementation Step 4: Implement the synchronous reset logic
    if (rst) begin
        // Reset the register to zero when rst is high
        shift_reg <= 8'd0;
    end else begin
        // Implementation Step 3: Implement the serial-in shift logic
        // Shift the serial input sin into the 8-bit register on each rising edge of the clock clk
        shift_reg <= {shift_reg[6:0], sin};
    end
end

// Implementation Step 5: Implement the parallel output logic
// Output the full 8-bit register contents in parallel on the pout[7:0] port
assign pout = shift_reg;

endmodule