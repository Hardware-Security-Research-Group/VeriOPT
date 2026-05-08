module TopModule(
    input  clk,
    input  rst_n, // Added reset signal
    input  d,
    output reg q
);

// Step 1: Declare the module and its ports
// (Already done in the module declaration)

// Step 2: Define the internal signals and registers
reg q_pos;
reg q_neg;
reg clk_pos;
reg clk_neg;
reg prev_clk;

// Step 3: Detect the positive and negative edges of the clock
always @(posedge clk) begin
    // Step 3: Detect the positive edge of the clock
    clk_pos <= 1'b1;
    prev_clk <= 1'b1;
end

always @(negedge clk) begin
    // Step 3: Detect the negative edge of the clock
    clk_neg <= 1'b1;
    prev_clk <= 1'b0;
end

always @(negedge clk or posedge clk) begin
    // Reset clk_pos and clk_neg
    if (~clk_pos && ~clk_neg) begin
        clk_pos <= 1'b0;
        clk_neg <= 1'b0;
    end else if (clk_pos || clk_neg) begin
        clk_pos <= 1'b0;
        clk_neg <= 1'b0;
    end
end

// Step 4: Implement the positive-edge triggered flip-flop
always @(posedge clk or negedge rst_n) begin
    // Step 4: Update the value of q_pos with the input data d
    if (~rst_n) begin
        // Step 7: Reset the internal signals and registers
        q_pos <= 1'b0;
    end else if (prev_clk == 1'b0) begin
        q_pos <= d;
    end
end

// Step 5: Implement the negative-edge triggered flip-flop
always @(negedge clk or negedge rst_n) begin
    // Step 5: Update the value of q_neg with the input data d
    if (~rst_n) begin
        // Step 7: Reset the internal signals and registers
        q_neg <= 1'b0;
    end else if (prev_clk == 1'b1) begin
        q_neg <= d;
    end
end

// Step 6: Combine the outputs of the two flip-flops
always @(posedge clk or negedge clk or negedge rst_n) begin
    // Step 6: Combine the outputs of the two flip-flops
    if (~rst_n) begin
        // Step 7: Reset the internal signals and registers
        q <= 1'b0;
    end else if (prev_clk == 1'b0) begin
        q <= q_pos;
    end else begin
        q <= q_neg;
    end
end

// Step 7: Reset the internal signals and registers
// Implemented in the above always blocks

endmodule