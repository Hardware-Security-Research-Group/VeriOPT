// Step 1: Define the module TopModule
module TopModule(
    input clk,
    input d,
    output reg q
);

// Step 3: Define internal signals for edge detection
reg rising_edge, falling_edge;

// Step 4a: Implement rising edge detection
always @(posedge clk or negedge clk) begin
    // Step 4a: Rising edge detection logic
    if (clk) rising_edge <= 1'b1;
    else rising_edge <= 1'b0;
end

// Step 4b: Implement falling edge detection
always @(posedge clk or negedge clk) begin
    // Step 4b: Falling edge detection logic
    if (~clk) falling_edge <= 1'b1;
    else falling_edge <= 1'b0;
end

// Step 3b: Use the edge detection signals as clocks for two flip-flops
reg q_rising, q_falling;

// Step 3c: Implement the flip-flops
always @(posedge rising_edge or negedge rising_edge) begin
    // Step 3c: Flip-flop triggered on rising edge
    if (rising_edge) q_rising <= d;
end

always @(posedge falling_edge or negedge falling_edge) begin
    // Step 3c: Flip-flop triggered on falling edge
    if (falling_edge) q_falling <= d;
end

// Step 5: Combine the outputs of the two flip-flops
always @(*) begin
    // Step 5: OR the outputs of the two flip-flops
    q <= q_rising | q_falling;
end

endmodule