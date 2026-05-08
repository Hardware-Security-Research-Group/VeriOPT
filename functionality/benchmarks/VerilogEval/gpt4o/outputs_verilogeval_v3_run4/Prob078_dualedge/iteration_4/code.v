module TopModule (
    input clk,  // Clock signal
    input d,    // Data input
    output reg q // Output
);

    reg d_last;  // Register to store the last state of d

    // Fix: Capture the current state of d and use XOR to detect edges
    always @(posedge clk or negedge clk) begin
        q <= d ^ d_last; // Toggle output based on edge detection
        d_last <= d;     // Update the last state
    end

endmodule