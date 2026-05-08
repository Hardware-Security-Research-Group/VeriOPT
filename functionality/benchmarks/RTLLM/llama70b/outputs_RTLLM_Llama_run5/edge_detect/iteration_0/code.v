module edge_detect (
    input clk,
    input rst_n,
    input a,
    output reg rise,
    output reg down
);

// Step 1: Declare register a_prev to store the previous value of input signal a
reg a_prev;

// Step 2: Always block for edge detection logic
always @(posedge clk or negedge rst_n) begin
    // Step 3: Reset logic
    if (!rst_n) begin
        // Reset a_prev, rise, and down to 0
        a_prev <= 0;
        rise <= 0;
        down <= 0;
    end else begin
        // Step 3: Edge detection logic
        if (a && !a_prev) begin
            // Rising edge: set rise to 1 and down to 0
            rise <= 1;
            down <= 0;
        end else if (!a && a_prev) begin
            // Falling edge: set down to 1 and rise to 0
            down <= 1;
            rise <= 0;
        end else begin
            // No edge: set both rise and down to 0
            rise <= 0;
            down <= 0;
        end
        // Update previous value of a
        a_prev <= a;
    end
end

endmodule