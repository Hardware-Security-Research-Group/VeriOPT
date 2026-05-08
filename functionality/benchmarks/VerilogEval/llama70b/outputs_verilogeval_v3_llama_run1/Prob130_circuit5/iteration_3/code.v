// Step 1: Determine the logic for output q based on input c
// Step 2: Implement the logic for output q using a case statement
// Step 3: Define the module TopModule with the specified input and output ports
module TopModule(
    input [3:0] a, 
    input [3:0] b, 
    input [3:0] c, 
    input [3:0] d, 
    input [3:0] e, 
    output reg [3:0] q 
);

// Step 4: Implement the logic for output q inside the module
always @(*)
begin
    // Use a case statement to determine the value of q based on the value of c
    case (c)
        4'd0: q = b; // If c is 0, q should be equal to b
        4'd1: q = e; // If c is 1, q should be equal to e
        4'd2: q = a; // If c is 2, q should be equal to a
        4'd3: q = d; // If c is 3, q should be equal to d
        default: 
            // Fix: Add more cases to handle values of c greater than 3
            // Since the value of c is a 4-bit number, we can simply assign the value of c to q
            // when c is greater than 3
            q = c; // If c is greater than 3, q should be equal to c
    endcase
end

// Step 5: Assign the value of q to the output port (already done in the always block)

endmodule