module TopModule (
    input  clk,  // Clock input
    input  d,    // Data input
    output reg q // Output (register type to hold state)
);

    // Intermediate registers to hold data
    reg d_pos, d_neg;

    // Fix: Capture data on positive edge
    always @(posedge clk) begin
        d_pos <= d; // Store data on positive edge
    end

    // Fix: Capture data on negative edge
    always @(negedge clk) begin
        d_neg <= d; // Store data on negative edge
    end

    // Fix: Update output q on any clock edge with intermediate latches
    always @(posedge clk or negedge clk) begin
        if (clk) begin
            q <= d_neg; // Update q with data from negative edge
        end else begin
            q <= d_pos; // Update q with data from positive edge
        end
    end

endmodule