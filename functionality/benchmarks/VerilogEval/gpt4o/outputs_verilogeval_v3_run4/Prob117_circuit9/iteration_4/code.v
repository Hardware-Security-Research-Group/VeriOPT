module TopModule (
    input clk,
    input a,
    output reg [2:0] q
);

// Internal reset signal for initialization
reg reset;

// Always Block for Sequential Logic with Proper Reset and Increment Logic
always @(posedge clk) begin
    // Implement Proper Reset Logic
    if (reset) begin
        q <= 3'b100; // Initialize q to 4 at the start
        reset <= 1'b0; // De-assert reset after initialization
    end else begin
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
end

// Initial block to set the reset signal
initial begin
    reset = 1'b1; // Assert reset initially
end

endmodule