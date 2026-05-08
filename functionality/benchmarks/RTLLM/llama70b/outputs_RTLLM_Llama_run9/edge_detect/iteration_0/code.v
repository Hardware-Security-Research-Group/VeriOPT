module edge_detect(
    input clk,
    input rst_n,
    input a,
    output reg rise,
    output reg down
);

// Step 1: Declare internal signals to store the previous value of the input signal 'a'
reg prev_a;

// Step 2: Initialize the output signals 'rise' and 'down' to 0
always @(posedge clk or negedge rst_n) begin
    // Step 3: Reset logic to reset the internal signals and output signals when 'rst_n' is low
    if (!rst_n) begin
        prev_a <= 0;
        rise <= 0;
        down <= 0;
    end else begin
        // Step 4: Detect rising edge of the input signal 'a'
        if (a == 1 && prev_a == 0) begin
            // Set 'rise' to 1 when a rising edge is detected
            rise <= 1;
        end else if (a == 0 && prev_a == 1) begin
            // Set 'down' to 1 when a falling edge is detected
            down <= 1;
        end else begin
            // Step 5: Set 'rise' and 'down' to 0 when no edge is detected
            rise <= 0;
            down <= 0;
        end
        
        // Step 6: Update the previous value of 'a'
        prev_a <= a;
    end
end

endmodule