module TopModule (
    input wire clk,
    input wire a,
    output reg [2:0] q
);

// Sequential Logic with Positive Edge Trigger
always @(posedge clk) begin
    // Conditional Logic
    if (a == 1'b1) begin
        // If 'a' is 1, set 'q' to 4
        q <= 3'b100;
    end else begin
        // If 'a' is 0, increment 'q' from its current value, wrapping around correctly
        q <= q + 1'b1;
    end
end

endmodule