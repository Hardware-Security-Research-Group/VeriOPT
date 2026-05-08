module TopModule(
    input  clk,
    input  reset,
    output [3:0] q
);

// Step 1: Parameter Declaration
parameter WIDTH = 4; // Define the width of the output port q as a parameter

// Step 2: Counter Register Declaration
reg [WIDTH-1:0] count; // 4-bit register to hold the current count value

// Step 3: Reset Logic
always @(posedge clk) begin
    // Implement the reset logic to reset the counter to 1 when the reset input is active high
    if (reset) begin
        // Reset the counter to 1
        count <= 4'd1; // Using non-blocking assignment to update the count register
    end else if (~reset) begin
        // Step 4: Counter Increment Logic
        // Implement the logic to increment the counter by 1 on every positive edge of the clock
        if (count == 4'd10) begin
            // Wrap around to 1 after reaching 10
            count <= 4'd1;
        end else begin
            // Increment the counter by 1
            count <= count + 4'd1;
        end
    end
end

// Step 5: Output Assignment
assign q = count; // Assign the current count value to the output port q

// Step 6: Sequential Logic
// The sequential logic is already implemented in the always block above

endmodule