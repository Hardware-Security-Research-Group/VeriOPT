`timescale 1ns/1ns

// Module declaration with specified ports
module edge_detect(
    input clk,          // Clock signal
    input rst_n,        // Active low reset signal
    input a,            // Input signal to detect edges
    output reg rise,    // Output signal indicating a rising edge
    output reg down     // Output signal indicating a falling edge
);

// Internal register to store the previous value of 'a'
reg a_prev;

// Always block for edge detection logic
always @(posedge clk or negedge rst_n) begin
    // Step 4: Reset condition - check if reset is active
    if (!rst_n) begin
        // Initialize the previous value of 'a' and output signals to 0
        a_prev <= 1'b0;
        rise <= 1'b0;
        down <= 1'b0;
    end else begin
        // Step 4c: Rising edge detection
        if (a_prev == 1'b0 && a == 1'b1) begin
            // Set rise to 1 when a rising edge is detected
            rise <= 1'b1;
        end else begin
            // Reset rise to 0 otherwise
            rise <= 1'b0;
        end
        
        // Step 4c: Falling edge detection
        if (a_prev == 1'b1 && a == 1'b0) begin
            // Set down to 1 when a falling edge is detected
            down <= 1'b1;
        end else begin
            // Reset down to 0 otherwise
            down <= 1'b0;
        end

        // Step 4d: Update the previous value of 'a' for the next clock cycle
        a_prev <= a;
    end
end

endmodule