// Define the siso_8bit module
// Step 1: Module Declaration
// 1a. Define the module name and input/output ports.
// 1b. Specify the widths of the input/output ports.
module siso_8bit(
    input clk,      // Clock input
    input rst,      // Synchronous reset (active high)
    input sin,      // Serial input
    output reg sout     // Serial output
);

// Step 2: Register Declaration
// 2a. Define the register type (e.g., reg) and width (8 bits).
// 2b. Initialize the register with a default value (e.g., 0).
reg [7:0] shift_reg;

// Step 3: Reset Logic
// 3a. Check the rst signal and clear the shift_reg when rst is high.
// 3b. Use a synchronous reset to ensure that the reset is triggered on the rising edge of the clk signal.
always @(posedge clk or posedge rst) begin
    // Step 3: Reset Logic
    // Fix: Added reset condition to drive sout to 0 when rst is high
    if (rst) begin
        // Clear the shift_reg when rst is high
        shift_reg <= 8'd0;
        // Drive sout to 0 when rst is high
        sout <= 1'b0;
    end else begin
        // Shift the data in shift_reg based on the sin input and the current state of the register
        // Step 4: Shift Logic
        shift_reg <= {shift_reg[6:0], sin};
    end
end

// Step 5: Output Logic
// 5a. Assign the LSB or MSB of the shift_reg to the sout output.
// 5b. Ensure that the output logic is triggered on the rising edge of the clk signal.
// Fix: Combined the reset logic and output logic into a single always block
always @(posedge clk or posedge rst) begin
    if (rst) begin
        sout <= 1'b0;
    end else begin
        sout <= shift_reg[0];
    end
end

endmodule