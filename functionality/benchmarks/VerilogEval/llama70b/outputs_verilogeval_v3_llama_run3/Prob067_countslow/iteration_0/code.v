module TopModule(
    input  clk,
    input  reset,
    input  slowena,
    output [3:0] q
);

// Step 1: Define parameters for the maximum count value and the number of bits required to represent the count
parameter MAX_COUNT = 9;
parameter COUNT_BITS = 4;

// Step 2: Declare a 4-bit register to store the current count value
reg [COUNT_BITS-1:0] count;

// Implementation of the reset logic (Step 3)
// Reset the count value to 0 when the reset input is high
always @(posedge clk) begin
    if (reset) begin
        // Reset the count value to 0
        count <= 0;
    end else if (slowena) begin
        // Step 4: Implement the count increment logic
        // Increment the count value by 1 when the slowena input is high and the current count value is less than the maximum count value (9)
        if (count < MAX_COUNT) begin
            count <= count + 1;
        end else begin
            // Step 5: Implement the count wraparound logic
            // Wrap the count value around to 0 when it reaches the maximum count value (9) and the slowena input is high
            count <= 0;
        end
    end
end

// Step 6: Assign the current count value to the output port q
assign q = count;

endmodule