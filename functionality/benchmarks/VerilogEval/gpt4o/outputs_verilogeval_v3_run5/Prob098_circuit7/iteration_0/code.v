module TopModule (
    input clk,   // Input clock signal
    input a,     // Input signal 'a'
    output reg q // Output signal 'q', declared as reg for sequential logic
);

// Step 3: Sequential Logic
// Implement an always block sensitive to the positive edge of 'clk'
always @(posedge clk) begin
    // Step 4: Logic Implementation
    if (a == 0)
        q <= 1;  // Set q to 1 if a is 0 on a rising clock edge
    else
        q <= 0;  // Set q to 0 if a is 1 on a rising clock edge
end

endmodule