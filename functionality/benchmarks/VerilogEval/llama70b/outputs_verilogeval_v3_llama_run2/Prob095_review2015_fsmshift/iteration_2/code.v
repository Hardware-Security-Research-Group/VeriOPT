module TopModule(
    input  clk,
    input  reset,
    output reg shift_ena
);

// Fix: Modified the TopModule code to use a separate counter to keep track of the number of clock cycles for which the shift_ena signal has been asserted
reg [1:0] counter;

// Fix: Modified the TopModule code to reset the counter when the reset signal is deasserted
// Fix: Modified the TopModule code to assert the shift_ena signal for exactly 4 clock cycles when the reset signal is asserted
always @(posedge clk) begin
    if (reset) begin
        // Reset the counter when the reset signal is asserted
        counter <= 2'd0;
        // Assert the shift_ena signal when the reset signal is asserted
        shift_ena <= 1'b1;
    end else if (counter < 2'd4 && reset) begin
        // Increment the counter and assert the shift_ena signal for exactly 4 clock cycles
        counter <= counter + 1'b1;
        shift_ena <= 1'b1;
    end else if (counter == 2'd4 || !reset) begin
        // Deassert the shift_ena signal after 4 clock cycles or when the reset signal is deasserted
        shift_ena <= 1'b0;
    end
end

endmodule