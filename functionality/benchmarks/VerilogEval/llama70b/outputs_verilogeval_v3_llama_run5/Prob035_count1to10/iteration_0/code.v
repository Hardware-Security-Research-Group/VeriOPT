module TopModule(
    input  clk,
    input  reset,
    output [3:0] q
);

// Step 1: Define the module and its ports
// Module TopModule is defined with input ports clk and reset, and output port q (4 bits)

// Step 2: Determine the counter's behavior
// The counter should count from 1 to 10, inclusive, and reset to 1 when reset is high

// Step 3: Choose a suitable data type for the counter
// A 4-bit register is used to store the count value
reg [3:0] count;

// Step 4: Implement the counter logic
// On the positive edge of the clk signal, increment the count value by 1 if it is less than 10
always @(posedge clk) begin
    // Step 6: Handle the reset condition
    // If the reset input is high, reset the count value to 1
    if (reset) begin
        count <= 1;
    end else if (count < 10) begin
        // Increment the count value by 1
        count <= count + 1;
    end else begin
        // If the count value reaches 10, reset it to 1
        count <= 1;
    end
end

// Step 5: Assign the count value to the output port
// Assign the count value to the q output port
assign q = count;

endmodule