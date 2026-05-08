module piso_8bit(
    input clk,          // Clock input
    input rst,          // Synchronous reset (active high)
    input load,         // Load enable signal (active high)
    input [7:0] pin,    // Parallel input
    output sout         // Serial output
);

    // Step 2: Register and Wire Declaration
    reg [7:0] shift_reg;  // 8-bit register to hold the shift register data
    wire temp_sout;       // Temporary wire to hold the serial output

    // Step 3: Synchronous Reset and Load Logic
    always @(posedge clk) begin
        if (rst) begin
            // If reset is active, clear the shift register
            shift_reg <= 8'b0;
        end
        else if (load) begin
            // If load is active, load the parallel input into the shift register
            shift_reg <= pin;
        end
        else begin
            // Step 4: Shift Logic
            // If load is not active, shift the register contents to the right
            shift_reg <= {1'b0, shift_reg[7:1]};
        end
    end

    // Step 5: Output Assignment
    // Assign the LSB of the shift register to the serial output
    assign temp_sout = shift_reg[0];
    assign sout = temp_sout;

endmodule