// Step 1: Define the TopModule
module TopModule(
    input  clk, // clock signal
    input  d,  // input data
    output q   // output data
);

// Step 2: Determine the Approach
// We will use two single-edge triggered flip-flops
// One for the positive edge and one for the negative edge

// Step 3: Design the Positive Edge Triggered Flip-Flop
reg pos_edge_q; // internal register for the positive edge flip-flop
always @(posedge clk) begin // Step 3: Implement the positive edge triggered flip-flop
    // Capture the input 'd' on the positive edge of 'clk'
    pos_edge_q <= d;
end

// Step 4: Design the Negative Edge Triggered Flip-Flop
reg neg_edge_q; // internal register for the negative edge flip-flop
always @(negedge clk) begin // Step 4: Implement the negative edge triggered flip-flop
    // Capture the input 'd' on the negative edge of 'clk'
    neg_edge_q <= d;
end

// Step 5: Combine the Outputs
// Use a multiplexer to select the output based on the clock signal
always @(*) begin // Step 5: Implement the multiplexer
    if (clk) begin // If the clock is high, select the positive edge output
        q <= pos_edge_q;
    end else begin // If the clock is low, select the negative edge output
        q <= neg_edge_q;
    end
end

endmodule