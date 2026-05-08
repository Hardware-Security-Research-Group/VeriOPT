module piso_8bit(
    input clk,       // Clock input
    input rst,       // Synchronous reset (active high)
    input load,      // Load enable signal (active high)
    input [7:0] pin, // Parallel input
    output sout      // Serial output
);

    // Step 2: Declare the necessary registers for data storage and output.
    reg [7:0] shift_reg; // Register to hold parallel data and perform serial shifting
    reg sout_reg;        // Register to hold the serial output bit

    // Step 3: Implement an always block triggered by clk and rst.
    always @(posedge clk) begin
        // Step 4: Implement reset logic to clear the register.
        if (rst) begin
            shift_reg <= 8'b0; // Clear the shift register on reset
        end
        // Step 5: Implement load logic to load parallel input data.
        else if (load) begin
            shift_reg <= pin; // Load parallel data into shift register
        end
        // Step 6: Implement shift logic for serial output.
        else begin
            sout_reg <= shift_reg[0];        // Assign LSB to sout_reg
            shift_reg <= shift_reg >> 1;     // Shift register right by one bit
        end
    end

    // Step 7: Connect the serial output register to the module's output port.
    assign sout = sout_reg; // Assign sout_reg to sout output

endmodule