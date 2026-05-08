// Module Declaration
module edge_detect (
    input clk,         // Clock signal
    input rst_n,       // Reset signal (active low)
    input a,           // Input signal
    output reg rise,   // Output signal indicating a rising edge
    output reg down    // Output signal indicating a falling edge
);

    // Register Declaration
    reg prev_a;  // Register to hold the previous state of the input signal 'a'

    // Step 3 - Edge Detection Logic
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            // Reset condition
            rise <= 0;
            down <= 0;
            prev_a <= 0;
        end else begin
            // Edge detection logic
            if (prev_a == 0 && a == 1) begin
                // Rising edge detected
                rise <= 1;
                down <= 0;
            end else if (prev_a == 1 && a == 0) begin
                // Falling edge detected
                rise <= 0;
                down <= 1;
            end else begin
                // No edge detected
                rise <= 0;
                down <= 0;
            end
            // Update previous state
            prev_a <= a;
        end
    end

endmodule