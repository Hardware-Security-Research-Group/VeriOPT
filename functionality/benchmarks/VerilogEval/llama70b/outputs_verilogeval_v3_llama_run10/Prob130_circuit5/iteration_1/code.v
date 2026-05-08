// Step 3: Define the module interface
module TopModule(
    input [3:0] a,
    input [3:0] b,
    input [3:0] c,
    input [3:0] d,
    input [3:0] e,
    // Fix: Changed the output q from wire to reg to allow assignment
    output reg [3:0] q
);

// Step 4: Implement the combinational circuit
// We will use a case statement to determine the value of q based on the value of c
// Step 5: Use conditional statements to determine the output
always @(*) begin
    // Step 6: Assign the output value
    case(c)
        4'd0: q = b; // When c is 0, q is equal to b
        4'd1: q = e; // When c is 1, q is equal to e
        4'd2: q = a; // When c is 2, q is equal to a
        4'd3: q = d; // When c is 3, q is equal to d
        // Fix: Added a default case to handle all other values of c
        default: q = 4'd15; // For all other values of c, q is equal to f (which we assume is 4'd15)
    endcase
end

endmodule