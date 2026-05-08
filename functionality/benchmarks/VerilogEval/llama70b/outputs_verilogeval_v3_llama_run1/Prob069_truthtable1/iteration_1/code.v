// TopModule implementation based on the provided truth table
// The output f is 1 when x2 is 1 or when x1 is 1, x2 is 0, and x3 is 1
module TopModule(
    input x3,  // Input x3
    input x2,  // Input x2
    input x1,  // Input x1
    output reg f   // Output f
);

// Step 1: Understand the Truth Table and Derive the Boolean Expression
// The output f is 1 when x2 is 1 or when x1 is 1, x2 is 0, and x3 is 1

// Step 2: Derive the Boolean Expression
// f = x2 || (x1 && !x2 && x3)

// Step 3: Implement the Boolean Expression using a case statement
// This implementation properly handles all possible combinations of the inputs
always @(*) begin
    // Use a case statement to implement the truth table
    case ({x3, x2, x1})
        // When x3, x2, and x1 are all 0, f should be 0
        3'b000: f = 0;
        // When x3 is 0, x2 is 0, and x1 is 1, f should be 0
        3'b001: f = 0;
        // When x3 is 0, x2 is 1, and x1 is 0, f should be 1
        3'b010: f = 1;
        // When x3 is 0, x2 is 1, and x1 is 1, f should be 1
        3'b011: f = 1;
        // When x3 is 1, x2 is 0, and x1 is 0, f should be 0
        3'b100: f = 0;
        // When x3 is 1, x2 is 0, and x1 is 1, f should be 1
        3'b101: f = 1;
        // When x3 is 1, x2 is 1, and x1 is 0, f should be 0
        3'b110: f = 0;
        // When x3, x2, and x1 are all 1, f should be 1
        3'b111: f = 1;
        // Default case: f should be 0
        default: f = 0;
    endcase
end

// Step 4-5: No additional steps required

endmodule