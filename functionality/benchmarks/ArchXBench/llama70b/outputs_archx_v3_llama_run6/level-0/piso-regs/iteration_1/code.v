// Step 1: Module Declaration
module piso_8bit(
    input clk,      // Clock input
    input rst,      // Synchronous reset (active high)
    input load,     // Load enable signal (active high)
    input [7:0] pin, // Parallel input
    output reg sout  // Serial output, FIX: Changed from wire to reg
);

// Step 2: Register Declaration
reg [7:0] shift_reg; // 8-bit register to store the parallel input data

// Step 3: Load Logic and Step 4: Shift Logic, Step 5: Reset Logic, Step 6: Output Logic
// Combine all the logic into one always block to avoid multiple driver issues
always @(posedge clk) begin
    // Step 5: Reset Logic
    if (rst) begin
        // Reset the register when rst is active
        shift_reg <= 8'd0;
        sout <= 1'b0; // FIX: Reset sout to 0 when rst is active
    end else if (load) begin
        // Load the parallel input data into the register when load is active
        shift_reg <= pin;
        sout <= pin[7]; // FIX: Output the most significant bit of the input data when load is active
    end else if (~load) begin
        // Step 4: Shift Logic
        // Shift the data out serially on subsequent clock cycles when load is inactive
        shift_reg <= {shift_reg[6:0], 1'b0};
        sout <= shift_reg[7]; // FIX: Output the most significant bit of the shift register
    end
end

// Step 7: Clock Edge Detection
// The clock edge detection is already handled by the posedge clk in the always block

endmodule