module piso_8bit(
    input clk,          // Clock input
    input rst,          // Synchronous reset (active high)
    input load,         // Load enable signal (active high)
    input [7:0] pin,    // Parallel input
    output reg sout     // Serial output
);

// Declare an 8-bit register to hold and shift data
reg [7:0] shift_reg;   

// Always block for synchronous operations
always @(posedge clk) begin
    // Synchronous Reset Logic
    if (rst) begin
        shift_reg <= 8'b0; // Clear the shift register
    end
    // Load Logic
    else if (load) begin
        shift_reg <= pin;  // Load parallel input into shift register
    end
    // Shift Logic (Modified to shift left by one)
    else begin
        shift_reg <= {shift_reg[6:0], 1'b0}; // Shift register left
    end
end

// Serial Output Assignment
always @(posedge clk) begin
    sout <= shift_reg[7]; // Assign MSB of shift_reg to sout (Fix: Output MSB first)
end

endmodule