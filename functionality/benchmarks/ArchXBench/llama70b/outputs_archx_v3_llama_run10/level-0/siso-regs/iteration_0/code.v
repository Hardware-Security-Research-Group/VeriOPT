module siso_8bit(
    input clk,
    input rst,
    input sin,
    output sout
);

// Step 1: Declare the module (already done in the module definition)

// Step 2: Define the internal registers
reg [7:0] shift_reg; // 8-bit register to store the shift register data

// Step 3: Implement the synchronous reset logic
always @(posedge clk) begin
    // Step 3: Reset the internal register on the rising edge of the rst signal
    if (rst) begin
        shift_reg <= 8'd0; // Reset the shift register to 0
    end else begin
        // Step 4: Implement the shift register logic
        // Shift the data in the internal register one bit to the right
        shift_reg <= {sin, shift_reg[7:1]}; // sin becomes the new MSB
    end
end

// Step 5: Implement the serial output logic
assign sout = shift_reg[0]; // LSB of the internal register becomes the sout output

endmodule