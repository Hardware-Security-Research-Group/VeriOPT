module TopModule (
    input wire clk,          // Clock signal
    input wire shift_ena,    // Shift enable signal
    input wire count_ena,    // Count enable signal
    input wire data,         // Input data for shifting
    output reg [3:0] q       // 4-bit output register
);

// Register to store the state of the shift register and counter
reg [3:0] q_reg;

// Sequential logic block triggered on the positive edge of the clock
always @(posedge clk) begin
    // Check if shift enable is high
    if (shift_ena) begin
        // Shift the register to the left and assign the input data to the LSB
        q_reg <= {q_reg[2:0], data};
    end
    // Check if count enable is high
    else if (count_ena) begin
        // Decrement the counter
        q_reg <= q_reg - 4'd1;
    end
end

// Continuously assign the value of q_reg to the output q
assign q = q_reg;

endmodule