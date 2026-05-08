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
        // step3-b: Otherwise, shift the data serially into the register, with the serial input (sin) becoming the most significant bit (MSB) of the register.
        // step3-c: The remaining bits in the register are shifted one position to the right.
        shift_reg <= {sin, shift_reg[7:1]}; // Shift data serially into the register
    end
end

// step4: The output logic simply assigns the contents of the register to the parallel output (pout).
assign pout = shift_reg; // Assign the contents of the register to the parallel output

endmodule