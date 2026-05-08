module TopModule (
    input clk,  // Clock signal
    input d,    // Data input
    output reg q // Output
);

    reg q_pos, q_neg;  // Latches for positive and negative edge

    // Fix: Latch for positive edge of clk
    always @(posedge clk) begin
        q_pos <= d;  // Capture data on positive edge
    end

    // Fix: Latch for negative edge of clk
    always @(negedge clk) begin
        q_neg <= d;  // Capture data on negative edge
    end

    // Fix: Combine the outputs to drive q
    always @(posedge clk or negedge clk) begin
        q <= clk ? q_pos : q_neg;  // Select output based on clock phase
    end

endmodule