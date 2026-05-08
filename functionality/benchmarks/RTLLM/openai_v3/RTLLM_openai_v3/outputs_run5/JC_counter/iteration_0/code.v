`timescale 1ns/1ns

// Module Declaration: JC_counter with specified input and output ports
module JC_counter (
    input clk,          // Clock signal
    input rst_n,        // Active-low reset signal
    output reg [63:0] Q // 64-bit output register
);

// Always block for clock and reset handling
always @(posedge clk or negedge rst_n) begin
    // Step 4: Reset Handling
    if (!rst_n) begin
        // Reset condition: Initialize Q to 0
        Q <= 64'b0;
    end else begin
        // Step 5: Johnson Counter Logic
        if (Q[0] == 0) begin
            // Increment: Shift right and set MSB to 1
            Q <= {1'b1, Q[63:1]};
        end else begin
            // Decrement: Shift right and set MSB to 0
            Q <= {1'b0, Q[63:1]};
        end
    end
end

endmodule