`timescale 1ns/1ns

// Step 1: Module Declaration
module edge_detect (
    input clk,         // Clock signal
    input rst_n,       // Active low reset signal
    input a,           // Input signal
    output reg rise,   // Output signal indicating a rising edge
    output reg down    // Output signal indicating a falling edge
);

// Step 2: Register Declaration
reg prev_a; // Register to hold the previous state of input 'a'

// Step 3: Edge Detection Logic
always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        // Reset condition - set registers to initial state
        prev_a <= 1'b0;
        rise <= 1'b0;
        down <= 1'b0;
    end else begin
        // Detect rising edge: previous 'a' was 0 and current 'a' is 1
        if (prev_a == 1'b0 && a == 1'b1) begin
            rise <= 1'b1;
            down <= 1'b0;
        // Detect falling edge: previous 'a' was 1 and current 'a' is 0
        end else if (prev_a == 1'b1 && a == 1'b0) begin
            rise <= 1'b0;
            down <= 1'b1;
        end else begin
            // No edge detected
            rise <= 1'b0;
            down <= 1'b0;
        end
        // Update previous state with current input
        prev_a <= a;
    end
end

endmodule