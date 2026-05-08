module TopModule (
    input clk,            // Clock input
    input reset,          // Active-high reset input
    output reg [4:0] q    // 5-bit output representing the state of the LFSR
);

    // Implement synchronous reset logic
    always @(posedge clk) begin
        if (reset) begin
            // Fix: Set `q` to a non-zero initial state
            // Ensure that this state is appropriate for maximal-length and does not repeat immediately
            q <= 5'b00001; // Use a standard initial state for maximal-length LFSR
        end else begin
            // Fix: Correct the LFSR operation with feedback at specified tap positions
            // Use the correct tap positions for feedback (positions 5 and 3 in 1-based index)
            q <= {q[3:0], q[4] ^ q[2]}; // Ensure feedback logic is correctly applied
        end
    end

endmodule