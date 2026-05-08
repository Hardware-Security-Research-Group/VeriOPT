`timescale 1ns/1ns

// Step 1: Declare the module JC_counter with input and output ports
module JC_counter (
    input clk,           // Clock signal
    input rst_n,         // Active-low reset signal
    output reg [63:0] Q  // 64-bit register representing the current count value
);

// Step 3: Initialize the always block for clock and reset sensitivity
always @(posedge clk or negedge rst_n) begin
    // Step 4: Check the reset condition
    if (!rst_n) begin
        Q <= 64'b0; // Reset the counter value to 0 when reset is active
    end else begin
        // Step 5: Implement the Johnson counter logic
        if (Q[0] == 0) begin
            Q <= {1'b1, Q[63:1]}; // Shift right and set MSB to 1 if LSB is 0
        end else begin
            Q <= {1'b0, Q[63:1]}; // Shift right and set MSB to 0 if LSB is 1
        end
    end
end

endmodule