module TopModule (
    input clk,    // Clock signal
    input ar,     // Asynchronous reset (active low)
    input d,      // Data input
    output reg q  // Data output
);

    reg ar_sync1, ar_sync2; // Intermediate registers for synchronizing the asynchronous reset

    // Synchronize the asynchronous reset signal
    always @(posedge clk or negedge ar) begin
        if (!ar) begin
            ar_sync1 <= 0;
            ar_sync2 <= 0;
        end else begin
            ar_sync1 <= 1;
            ar_sync2 <= ar_sync1;
        end
    end

    // D Flip-Flop with synchronized reset
    always @(posedge clk or negedge ar_sync2) begin
        if (!ar_sync2) begin
            q <= 0;  // Reset q if synchronized reset is active
        end
        else begin
            q <= d;  // Capture the input d into q on clock edge
        end
    end

    // Note: The improvement added synchronizer logic for the asynchronous reset signal
    // to ensure it is stable and prevent glitches on reset release.

endmodule