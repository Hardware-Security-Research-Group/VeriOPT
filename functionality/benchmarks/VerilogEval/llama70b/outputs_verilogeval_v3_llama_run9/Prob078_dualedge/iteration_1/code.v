// Step 1: Define the module TopModule
module TopModule(
    input clk,
    input d,
    output reg q
);

// Step 2: Define internal signals for edge detection
reg prev_clk;
reg rising_edge, falling_edge;

// Step 3: Implement edge detection
// Fix: Correctly detect rising and falling edges by comparing current clock state with its previous state
always @(posedge clk or negedge clk) begin
    // Step 3a: Update previous clock state
    prev_clk <= clk;
    // Step 3b: Detect rising edge
    if (clk &&!prev_clk) rising_edge <= 1'b1;
    // Step 3c: Detect falling edge
    else if (!clk && prev_clk) falling_edge <= 1'b1;
    // Step 3d: Reset edge detection signals when not on an edge
    else begin
        rising_edge <= 1'b0;
        falling_edge <= 1'b0;
    end
end

// Step 4: Implement flip-flops for rising and falling edges
reg q_rising, q_falling;

// Step 5: Capture input data at rising edge
always @(posedge rising_edge) begin
    // Fix: Correctly capture input data at rising edge
    q_rising <= d;
end

// Step 6: Capture input data at falling edge
always @(posedge falling_edge) begin
    // Fix: Correctly capture input data at falling edge
    q_falling <= d;
end

// Step 7: Update output q at both rising and falling edges
// Fix: Update output q at both edges to accurately represent dual-edge triggered flip-flop behavior
always @(posedge clk or negedge clk) begin
    // Step 7a: Update output q if on a rising or falling edge
    if (rising_edge || falling_edge) q <= d;
end

// Step 8: Initialize registers to avoid undefined behavior
initial begin
    // Fix: Initialize registers to 0
    q_rising = 1'b0;
    q_falling = 1'b0;
    q = 1'b0;
end

endmodule