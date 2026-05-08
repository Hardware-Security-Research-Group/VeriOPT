module TopModule(
    input clk,
    input reset,
    output reg [9:0] q
);

// Step 1: Declare the module and its ports
// a. Declare the module name as "TopModule".
// b. Declare the input ports "clk" and "reset".
// c. Declare the output port "q" with a width of 10 bits.

// Step 2: Define the counter
// a. Define a 10-bit register to hold the count value.
reg [9:0] count;

// Step 3: Implement the counter logic
// a. Create a sequential logic block that increments the count value on every positive edge of the clock signal "clk".
// b. Use a conditional statement to check if the count value has reached the maximum value (999) and reset it to 0 if necessary.
always @(posedge clk) begin
    // Step 5: Handle the reset condition
    // a. Use a synchronous reset to reset the count value to 0 when the "reset" signal is active high.
    if (reset) begin
        count <= 10'd0;
    end else if (count == 10'd999) begin
        count <= 10'd0;
    end else begin
        count <= count + 10'd1;
    end
end

// Step 4: Assign the output
// a. Assign the count value to the output port "q".
always @(*) begin
    q = count;
end

endmodule