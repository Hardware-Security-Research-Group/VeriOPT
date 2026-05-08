`timescale 1ns/1ns

// Module Declaration
module edge_detect (
    input clk,       // Clock signal
    input rst_n,     // Reset signal (active low)
    input a,         // Input signal to detect edges
    output reg rise, // Output signal indicating a rising edge
    output reg down  // Output signal indicating a falling edge
);

// Register to store the previous value of 'a'
reg prev_a;

// Always block for edge detection logic
always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        // Reset condition: Initialize registers
        prev_a <= 1'b0; // Set previous value of 'a' to 0
        rise <= 1'b0;   // Set rise output to 0
        down <= 1'b0;   // Set down output to 0
    end else begin
        // Edge detection logic
        if (prev_a == 1'b0 && a == 1'b1) begin
            // Rising edge detected
            rise <= 1'b1; // Set rise output to 1
            down <= 1'b0; // Set down output to 0
        end else if (prev_a == 1'b1 && a == 1'b0) begin
            // Falling edge detected
            rise <= 1'b0; // Set rise output to 0
            down <= 1'b1; // Set down output to 1
        end else begin
            // No edge detected
            rise <= 1'b0; // Set rise output to 0
            down <= 1'b0; // Set down output to 0
        end
        // Update the previous value of 'a'
        prev_a <= a; // Assign current 'a' to prev_a for next cycle detection
    end
end

endmodule