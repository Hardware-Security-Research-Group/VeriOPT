module TopModule(
    input clk,
    input reset,
    output reg shift_ena
);

// Step 1: Define the Module and Ports
// Module name is TopModule with input ports clk and reset, and output port shift_ena

// Step 2: Determine the Reset Behavior
// When reset is high, assert shift_ena for exactly 4 clock cycles
reg [1:0] reset_counter; // counter to count the number of clock cycles since reset was asserted

// Step 3: Implement the Reset Counter
// The counter should be reset to 0 when reset is deasserted
always @(posedge clk) begin
    // Step 3: Implement the Reset Counter
    if (reset) begin
        // If reset is high, reset the counter to 0 and assert shift_ena
        reset_counter <= 2'd0;
        shift_ena <= 1'b1;
    end else if (reset_counter < 2'd4) begin
        // If reset is low and counter is less than 4, increment the counter
        reset_counter <= reset_counter + 1'b1;
        shift_ena <= 1'b1;
    end else begin
        // If reset is low and counter is 4 or more, set shift_ena to 0
        shift_ena <= 1'b0;
    end
end

// No other logic is required as the above always block handles all the implementation steps

endmodule