module TopModule (
    input  clk,  // Clock input
    input  d,    // Data input
    output reg q // Output (register type to hold state)
);

    // Latch data on positive edge
    reg q_pos;
    always @(posedge clk) begin
        q_pos <= d; // Capture data on positive edge
    end

    // Latch data on negative edge
    reg q_neg;
    always @(negedge clk) begin
        q_neg <= d; // Capture data on negative edge
    end

    // Combine the outputs using an always block
    // Fix: Update q on both posedge and negedge
    always @(posedge clk or negedge clk) begin
        q <= clk ? q_neg : q_pos; // Assign combined output
    end

endmodule