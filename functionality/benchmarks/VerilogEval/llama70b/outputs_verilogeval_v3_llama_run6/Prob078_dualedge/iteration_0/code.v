// Step 1: Declare the TopModule with the required ports
module TopModule(
    input  clk, // input clock signal
    input  d,   // input data signal
    output q    // output signal
);

// Step 2: Detect the rising and falling edges of the clock signal clk
reg clk_prev; // previous clock value
reg rising_edge; // detect rising edge
reg falling_edge; // detect falling edge

// Step 2: Detect the rising edge of the clock signal clk
always @(posedge clk) begin
    // Step 2: Update the previous clock value
    clk_prev <= 1'b1;
end

always @(negedge clk) begin
    // Step 2: Update the previous clock value
    clk_prev <= 1'b0;
end

always @(*) begin
    // Step 2: Detect the rising edge
    rising_edge = (clk == 1'b1) && (clk_prev == 1'b0);
    // Step 2: Detect the falling edge
    falling_edge = (clk == 1'b0) && (clk_prev == 1'b1);
end

// Step 3: Implement a flip-flop that captures the input d on both the rising and falling edges of the clock clk
reg q_reg; // register to store the output

// Step 3: Update the output q on both rising and falling edges
always @(posedge clk or negedge clk) begin
    if (rising_edge || falling_edge) begin
        // Step 3: Capture the input d on both rising and falling edges
        q_reg <= d;
    end
end

// Step 4: Assign the output q
assign q = q_reg;

endmodule