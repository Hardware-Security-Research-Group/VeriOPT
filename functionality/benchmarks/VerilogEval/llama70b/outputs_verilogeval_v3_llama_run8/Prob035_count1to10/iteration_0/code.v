module TopModule(
    input clk,
    input reset,
    output reg [3:0] q
);

// Step 1: Define the module and its interface
// The module name is TopModule with input ports clk and reset, and output port q (4 bits)

// Step 2: Determine the counter's behavior
// The counter should count from 1 to 10, inclusive, and reset to 1 when reset is high

// Step 3: Choose a suitable counter implementation
// Using a 4-bit binary counter to count from 1 to 10

// Step 4: Implement the counter logic
// Using a register to store the current count value
reg [3:0] count;

always @(posedge clk) begin
    // On each positive edge of the clock, increment the count value unless it reaches 10
    if (reset) begin
        // Step 6: Handle the reset condition
        // Reset the counter to 1 when reset is high
        count <= 4'd1;
    end else if (count == 4'd10) begin
        // If the count value reaches 10, wrap around to 1
        count <= 4'd1;
    end else begin
        // Otherwise, increment the count value
        count <= count + 4'd1;
    end
end

// Step 5: Assign the count value to the output port
// Assign the count value to the q output port
assign q = count;

endmodule