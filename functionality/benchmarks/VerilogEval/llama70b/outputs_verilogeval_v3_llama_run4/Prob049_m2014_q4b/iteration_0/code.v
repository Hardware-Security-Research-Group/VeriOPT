module TopModule(
    input  clk, // Step 1: Declare the module and its ports
    input  ar, // Step 1: Declare the module and its ports
    input  d,  // Step 1: Declare the module and its ports
    output reg q  // Step 1: Declare the module and its ports
);

// Step 2: Determine the reset condition
// The asynchronous reset condition 'ar' will be handled in the always block

// Step 3: Implement the D flip-flop logic
// The D flip-flop will be positive edge triggered and will update its output 'q' on the rising edge of the clock 'clk'
always @(posedge clk or negedge ar) begin // Step 3: Implement the D flip-flop logic
    if (!ar) begin // Step 2: Handle the asynchronous reset condition
        // If 'ar' is asserted, reset the output 'q' to 0
        q <= 1'b0;
    end else begin
        // If 'ar' is not asserted, update the output 'q' on the rising edge of the clock 'clk'
        q <= d;
    end
end

endmodule