module piso_8bit(
    input clk,       // Clock input
    input rst,       // Synchronous reset (active high)
    input load,      // Load enable signal (active high)
    input [7:0] pin, // Parallel input
    output reg sout  // Serial output
);

    // Step 2: Declare the necessary registers for data storage and output.
    reg [7:0] shift_reg; // Register to hold parallel data and perform serial shifting

    // Step 3: Implement an always block triggered by clk and rst.
    always @(posedge clk) begin
        // Step 4: Implement reset logic to clear the register.
        if (rst) begin
            shift_reg <= 8'b0; // Clear the shift register on reset
            sout <= 1'b0;      // Fix: Initialize sout to 0 to avoid unknown state
        end
        // Step 5: Implement load logic to load parallel input data.
        else if (load) begin
            shift_reg <= pin; // Load parallel data into shift register
        end
        // Step 6: Implement shift logic for serial output.
        else begin
            sout <= shift_reg[7];          // Fix: Assign MSB to sout for correct order
            shift_reg <= shift_reg << 1;   // Fix: Shift register left by one bit for MSB first
        end
    end

endmodule