`timescale 1ns/1ns

module edge_detect (
    input clk,        // Input clock signal
    input rst_n,      // Active low reset signal
    input a,          // Input signal to detect edges
    output reg rise,  // Output signal indicating a rising edge
    output reg down   // Output signal indicating a falling edge
);

    // Step 2: Register Declarations
    reg a_delayed;    // Register to hold the previous state of 'a'

    // Step 3: Edge Detection Logic
    always @(posedge clk or negedge rst_n) begin
        // Substep 3a: Reset Condition
        if (!rst_n) begin
            a_delayed <= 0;
            rise <= 0;
            down <= 0;
        end else begin
            // Substep 3b: Edge Detection
            // Check for rising edge
            if (a == 1 && a_delayed == 0) begin
                rise <= 1;
                down <= 0;
            end
            // Check for falling edge
            else if (a == 0 && a_delayed == 1) begin
                rise <= 0;
                down <= 1;
            end
            // No edge detected
            else begin
                rise <= 0;
                down <= 0;
            end

            // Step 4: Update Previous State
            a_delayed <= a;
        end
    end

endmodule