module TopModule (
    input clk,   // Input clock signal
    input a,     // Input signal 'a'
    output reg q // Output register 'q'
);

// Sequential logic triggered on the positive edge of 'clk'
always @(posedge clk) begin
    // State transitions based on the value of 'a'
    if (a == 0) begin
        q <= 1; // Set 'q' to 1 if 'a' is 0
    end else begin
        q <= 0; // Set 'q' to 0 if 'a' is 1
    end
end

endmodule