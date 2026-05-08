module TopModule (
    input wire clk,     // Input clock signal
    input wire reset,   // Active-high synchronous reset signal
    output reg [4:0] q  // 5-bit output representing the state of the LFSR
);

    // Correct Feedback Logic
    // Ensure feedback XORs the correct tap positions for a maximal-length sequence
    wire feedback;
    assign feedback = q[0] ^ q[2]; // Feedback logic for specified taps

    // LFSR logic using always block triggered on positive edge of clk
    always @(posedge clk) begin
        if (reset) begin
            // If reset is high, set LFSR to initial non-zero state
            q <= 5'b00001; // Initialize to 1 to avoid all-zero state
        end else begin
            // Shift LFSR and update with feedback
            q <= {feedback, q[4:1]}; // Correct shift and update LFSR
        end
    end

endmodule