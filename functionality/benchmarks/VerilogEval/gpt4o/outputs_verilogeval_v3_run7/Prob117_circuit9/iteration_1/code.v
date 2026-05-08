module TopModule (
    input wire clk,
    input wire a,
    output reg [2:0] q
);

// Register Declaration
reg [2:0] q_next;

// Sequential Logic with Positive Edge Trigger
always @(posedge clk) begin
    // Conditional Logic
    if (a == 1'b1) begin
        // Fix: If 'a' is 1, set 'q' to 4
        q <= 3'b100;
    end else begin
        // Fix: If 'a' is 0 and q is 4, start counting from 5
        if (q == 3'b100) begin
            q <= 3'b101; // Start from 5 when 'a' becomes 0
        end else begin
            // Fix: Increment 'q' and wrap around correctly
            q <= q + 1'b1;
        end
    end
end

endmodule