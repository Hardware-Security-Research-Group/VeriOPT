module TopModule (
    input clk,   // Step 1: Declare the input port clk
    input d,     // Step 1: Declare the input port d
    input r,     // Step 1: Declare the input port r
    output reg q // Step 1: Declare the output port q, which is a register
);

// Step 3: Create an always block triggered on the positive edge of clk
always @(posedge clk) begin
    // Step 4a: Check if the reset signal r is active (high)
    if (r) begin
        q <= 1'b0; // Reset the output q to 0
    end
    else begin
        q <= d; // Step 4b: Assign the value of d to q if reset is not active
    end
end

endmodule