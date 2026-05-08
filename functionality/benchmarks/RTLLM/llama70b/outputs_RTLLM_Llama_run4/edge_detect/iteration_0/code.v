module edge_detect(
    input clk,
    input rst_n,
    input a,
    output reg rise,
    output reg down
);

// Step 1: Declare registers to store the previous state of input signal a
reg prev_a;

// Step 2: Detect rising and falling edges
always @(posedge clk or negedge rst_n) begin
    // Step 3: Reset prev_a to 0 on reset
    if (!rst_n) begin
        prev_a <= 1'b0;
        rise <= 1'b0;
        down <= 1'b0;
    end else begin
        // Update prev_a with the current value of a on the previous clock cycle
        prev_a <= a;
        
        // Step 4: Compare the current value of a with prev_a to detect rising and falling edges
        if (a == 1'b1 && prev_a == 1'b0) begin
            // Step 5: Rising edge detected
            rise <= 1'b1;
            down <= 1'b0;
        end else if (a == 1'b0 && prev_a == 1'b1) begin
            // Step 6: Falling edge detected
            rise <= 1'b0;
            down <= 1'b1;
        end else begin
            // Step 7: No edge detected
            rise <= 1'b0;
            down <= 1'b0;
        end
    end
end

endmodule