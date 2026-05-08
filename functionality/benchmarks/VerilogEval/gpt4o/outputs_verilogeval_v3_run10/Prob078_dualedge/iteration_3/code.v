module TopModule (
    input  clk,  // Clock input
    input  d,    // Data input
    output reg q // Output (register type to hold state)
);

    // Fix: Capture data on both edges and update the output directly
    always @(posedge clk or negedge clk) begin
        q <= d; // Directly assign input to output on both edges
    end

endmodule