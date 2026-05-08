module sipo_8bit(
    input clk,
    input rst,
    input sin,
    output [7:0] pout
);

// step1: Define the width of the shift register (8 bits) and the input and output ports.
// The module ports are already defined in the problem statement.

// step2: Declare an 8-bit register to store the shifted data.
reg [7:0] shift_reg; // 8-bit register to store the shifted data

// step3: The first always block is responsible for the synchronous reset and shifting the data serially into the register.
always @(posedge clk) begin
    // step3-a: On the rising edge of the clock, if the reset signal is high, clear the register.
    if (rst) begin 
        shift_reg <= 8'd0; // Clear the register on reset
    end else begin 
        // step3-b: Otherwise, shift the data serially into the register.
        // FIX: Shift the serial input into the LSB of the register, instead of the MSB.
        // Original code: shift_reg <= {sin, shift_reg[7:1]}; // Shift data serially into the register (MSB)
        shift_reg <= {shift_reg[6:0], sin}; // Shift data serially into the register (LSB) - FIX
    end
end

// step4: The output logic simply assigns the contents of the register to the parallel output (pout).
assign pout = shift_reg; // Assign the contents of the register to the parallel output

endmodule