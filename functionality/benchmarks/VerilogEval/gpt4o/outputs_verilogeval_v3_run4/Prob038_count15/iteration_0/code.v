module TopModule (
    input clk,
    input reset,
    output reg [3:0] q
);

// Step 2: Register Declaration
// Declare a 4-bit register named 'counter' to store the current count value
reg [3:0] counter;

// Step 3: Sequential Logic
// Use an always block sensitive to the positive edge of the clock
always @(posedge clk) begin
    // Step 4: Reset Logic
    if (reset) begin
        // If reset is high, set the counter to 0
        counter <= 4'd0;
    end
    else begin
        // Step 5: Counting Logic
        // Increment the counter
        counter <= counter + 1'b1;
    end
end

// Step 6: Output Assignment
// Assign the value of counter to the output q
assign q = counter;

endmodule