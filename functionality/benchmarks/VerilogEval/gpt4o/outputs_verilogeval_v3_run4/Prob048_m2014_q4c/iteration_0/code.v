module TopModule (
    input clk,    // Clock input
    input d,      // Data input
    input r,      // Synchronous reset input
    output reg q  // Output of the D flip-flop
);

// Step 1: Declare the module with input and output ports
// (This is done in the module declaration above)

// Step 2: Register Declaration
// The output 'q' is declared as a reg type in the module's port list

// Step 3: Always block for D Flip-Flop Operation
always @(posedge clk) begin
    // Step 3.1: Check for synchronous reset
    if (r) begin
        q <= 0;  // Step 3.1.a: Reset the output to 0
    end else begin
        q <= d;  // Step 3.2: Standard D flip-flop operation, assign 'd' to 'q'
    end
end

// Step 4: Assign Output
// The output 'q' is directly assigned as it is declared as a reg in the module's port list

endmodule