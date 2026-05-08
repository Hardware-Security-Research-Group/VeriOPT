// Step 1: Declare the module and ports
module edge_detect(
    input clk,
    input rst_n,
    input a,
    output reg rise,
    output reg down
);

// Step 2: Define the internal signals and registers
reg prev_a;

// Step 3: Implement the edge detection logic
// Step 4: Handle the reset condition
// Step 5: Update the previous state of signal `a`
always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        // Step 4: Handle the reset condition
        prev_a <= 1'b0;
        rise <= 1'b0;
        down <= 1'b0;
    end else begin
        // Step 5: Update the previous state of signal `a` for next clock cycle
        reg next_prev_a;
        next_prev_a = a;
        
        // Step 3: Implement the edge detection logic
        if (a && !prev_a) begin
            // If `a` has risen, set `rise` to 1 and `down` to 0
            rise <= 1'b1;
            down <= 1'b0;
        end else if (!a && prev_a) begin
            // If `a` has fallen, set `down` to 1 and `rise` to 0
            down <= 1'b1;
            rise <= 1'b0;
        end else begin
            // If there is no edge, set both `rise` and `down` to 0
            rise <= 1'b0;
            down <= 1'b0;
        end
        
        // Update the previous state of signal `a` for next clock cycle
        prev_a <= next_prev_a;
    end
end

endmodule