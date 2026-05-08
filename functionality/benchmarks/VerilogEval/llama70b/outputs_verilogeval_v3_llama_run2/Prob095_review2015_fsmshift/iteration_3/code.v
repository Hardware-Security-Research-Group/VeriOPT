module TopModule(
    input  clk,
    input  reset,
    output reg shift_ena
);

// Fix: Add a counter to keep track of the number of clock cycles for which the shift_ena signal has been asserted
reg [1:0] counter;

// Fix: Modify the TopModule code to assert the shift_ena signal for exactly 4 clock cycles when the reset signal is asserted
// Fix: Add an additional condition to the else if statement to handle the case where the reset signal is deasserted before the counter reaches 4
always @(posedge clk) begin
    if (reset) begin
        // Reset the counter when the reset signal is asserted
        counter <= 2'd0;
        // Assert the shift_ena signal when the reset signal is asserted
        shift_ena <= 1'b1;
    end else if (reset && counter < 2'd4) begin
        // Increment the counter and assert the shift_ena signal for exactly 4 clock cycles
        counter <= counter + 1'b1;
        shift_ena <= 1'b1;
    end else if (!reset || counter == 2'd4) begin
        // Deassert the shift_ena signal when the reset signal is deasserted or when the counter reaches 4
        shift_ena <= 1'b0;
        // Reset the counter when the reset signal is deasserted or when the counter reaches 4
        counter <= 2'd0;
    end
end

endmodule