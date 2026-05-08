// Step 1: Declare the module TopModule
module TopModule(
    input a, // Input port a
    input b, // Input port b
    input sel, // Input port sel
    output reg out // Output port out
);

// Step 2: Implement the multiplexer logic
// Implement the logic for the 2-to-1 multiplexer
always @(*) begin
    // Step 2a: Check the value of sel to determine which input to pass to out
    // If sel is 0, assign a to out
    if (sel == 1'b0) begin
        // Step 2b: Assign the value of a to out when sel is 0
        out = a;
    end else begin
        // Step 2c: If sel is not 0, assign b to out
        out = b;
    end
end

endmodule