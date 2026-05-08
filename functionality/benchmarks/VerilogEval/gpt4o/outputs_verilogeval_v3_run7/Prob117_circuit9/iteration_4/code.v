module TopModule (
    input wire clk,
    input wire a,
    output reg [2:0] q
);

// Sequential Logic with Positive Edge Trigger
always @(posedge clk) begin
    // Conditional Logic
    if (a == 1'b1) begin
        // Fix: If 'a' is 1, set 'q' to 4
        q <= 3'b100;
    end else begin
        // Fix: If 'a' is 0, increment 'q' starting from its current value
        if (q == 3'b111) begin
            // Fix: Wrap around to 0 after reaching 7
            q <= 3'b000;
        end else begin
            // Fix: Increment 'q'
            q <= q + 1'b1;
        end
    end
end

endmodule