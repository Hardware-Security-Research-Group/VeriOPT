`timescale 1ns/1ns

// Step 1: Module Declaration
module edge_detect (
    input clk,          // Clock signal
    input rst_n,        // Reset signal (active low)
    input a,            // Input signal
    output reg rise,    // Output signal indicating a rising edge
    output reg down     // Output signal indicating a falling edge
);

// Step 2: Register Declaration
reg prev_a;    // Register to store the previous state of input 'a'

// Step 3: Edge Detection Logic
always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        // Reset Condition
        prev_a <= 0;   // Initialize previous state to 0
        rise <= 0;     // Initialize rise output to 0
        down <= 0;     // Initialize down output to 0
    end else begin
        // Edge Detection
        if (a && !prev_a) begin
            // Rising Edge Detection
            rise <= 1;  // Set rise output to 1
        end else begin
            rise <= 0;  // Reset rise output to 0 if no rising edge detected
        end

        if (!a && prev_a) begin
            // Falling Edge Detection
            down <= 1;  // Set down output to 1
        end else begin
            down <= 0;  // Reset down output to 0 if no falling edge detected
        end

        // Update the previous state with the current state of 'a'
        prev_a <= a;   
    end
end

endmodule