// Step 3: Define the module interface
// Fix: Declare q as a reg instead of a wire to allow procedural assignment
module TopModule (
    input [3:0] a, 
    input [3:0] b, 
    input [3:0] c, 
    input [3:0] d, 
    input [3:0] e, 
    output reg [3:0] q // Fix: Declare q as a reg
);

// Step 4: Implement the combinational circuit logic
// Step 4a: Determine the output value q based on the value of c
// When c is 0, q = b
// When c is 1, q = e
// When c is 2, q = a
// When c is 3, q = d
// When c is greater than 3, q = f (which is not a valid input value)
// Fix: Make the always block sensitive to all inputs
always @(*) begin
    // Step 4b: Use a case statement to implement the logic
    case (c)
        4'd0: q = b; // Step 4c: When c is 0, q = b
        4'd1: q = e; // Step 4d: When c is 1, q = e
        4'd2: q = a; // Step 4e: When c is 2, q = a
        4'd3: q = d; // Step 4f: When c is 3, q = d
        default: q = 4'd15; // Step 4g: When c is greater than 3, q = f (which is not a valid input value)
    endcase
    // Step 5: Assign the output value
    // The output value is assigned based on the logic implemented in the case statement
end

// Step 6: Verify the module (no code required for this step)

endmodule