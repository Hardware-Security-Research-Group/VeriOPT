// Step 1: Declare the module
module TopModule(
    input clk, // clock signal
    input ar,  // asynchronous reset signal
    input d,   // input data
    output reg q // output data
);

// Step 2: Implement the D flip flop logic
// Step 3: Use a always block for the sequential logic
// Step 4: Assign the output
always @(posedge clk or negedge ar) begin
    // Step 4: If the asynchronous reset (ar) is asserted, the output (q) should be reset to 0
    if (!ar) begin
        q <= 1'b0;
    end
    // Step 4: If the clock signal (clk) has a positive edge, the output (q) should be updated to the value of the input (d)
    else if (posedge clk) begin
        q <= d;
    end
end

// No need for step 5 in the code as it is for testing the module
endmodule