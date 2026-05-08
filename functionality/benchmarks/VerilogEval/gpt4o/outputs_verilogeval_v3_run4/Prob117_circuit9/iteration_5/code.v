module TopModule (
    input clk,
    input a,
    output reg [2:0] q
);

// Always Block for Sequential Logic
always @(posedge clk) begin
    // Condition when 'a' is high
    if (a) begin
        q <= 3'b100; // Keep q at 4 when 'a' is 1
    end
    // Condition when 'a' is low
    else begin
        // Increment q by 1
        q <= q + 1;
        // Ensure wrap-around logic for q
        if (q == 3'b111) begin
            q <= 3'b000; // Reset q to 0 when it reaches 7
        end
    end
end

endmodule