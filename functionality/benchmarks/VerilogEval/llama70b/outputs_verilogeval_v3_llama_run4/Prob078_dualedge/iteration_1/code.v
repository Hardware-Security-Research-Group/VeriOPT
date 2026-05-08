// Implementation Step 1: Declare the module TopModule with the specified interface
module TopModule(
    input  clk,
    input  d,
    output reg q // Fix: Changed from wire to reg to allow assignment
);

// Implementation Step 2: Declare internal signals and registers
reg q_pos; // output of the positive-edge triggered flip-flop
reg q_neg; // output of the negative-edge triggered flip-flop
reg clk_prev; // previous value of the clock signal
reg pos_edge; // positive-edge detection signal
reg neg_edge; // negative-edge detection signal

// Implementation Step 3: Detect the positive and negative edges of the clock signal
// Use a simple edge detection circuit to generate pos_edge and neg_edge signals
always @(posedge clk or negedge clk) begin
    // Implementation Step 3a: Update the previous value of the clock signal
    clk_prev <= clk;
    // Implementation Step 3b: Detect the positive edge
    if (clk && !clk_prev) begin
        pos_edge <= 1'b1;
    end else begin
        pos_edge <= 1'b0;
    end
    // Implementation Step 3c: Detect the negative edge
    if (!clk && clk_prev) begin
        neg_edge <= 1'b1;
    end else begin
        neg_edge <= 1'b0;
    end
end

// Implementation Step 4: Implement the positive-edge triggered flip-flop
always @(posedge clk) begin
    // Implementation Step 4a: Update q_pos on the positive edge of the clock signal
    if (pos_edge) begin
        q_pos <= d;
    end
end

// Implementation Step 5: Implement the negative-edge triggered flip-flop
always @(negedge clk) begin
    // Implementation Step 5a: Update q_neg on the negative edge of the clock signal
    if (neg_edge) begin
        q_neg <= d;
    end
end

// Implementation Step 6: Combine the outputs of the two flip-flops
always @(posedge clk or negedge clk) begin
    // Implementation Step 6a: Update the output q
    if (pos_edge) begin
        q <= q_pos;
    end else if (neg_edge) begin
        q <= q_neg;
    end
end

// Implementation Step 7: Initialize the previous value of the clock signal
initial begin
    clk_prev <= 1'b0;
    q <= 1'b0; // Fix: Initialize q to avoid undefined value
end

endmodule