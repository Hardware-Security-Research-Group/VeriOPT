// Step 1: Define the module and its ports
module comparator_4bit(input [3:0] a, input [3:0] b, output gt, output eq, output lt);

// Step 2: Determine the comparison logic
// We will use logic expressions to compare the two 4-bit inputs a and b
// Step 2a: Compare the most significant bits (MSBs) of a and b
// Step 2b: If the MSBs are equal, compare the next most significant bits, and so on

// Step 3: Implement the comparison logic
// Step 3a: Use logic expressions to implement the comparison logic
// We will use the following logic expressions:
// gt = (a > b)
// eq = (a == b)
// lt = (a < b)
// Step 3b: Alternatively, we could use a case structure to implement the comparison logic
// However, logic expressions are more concise and efficient in this case

// Step 4: Assign the output values
// Step 4a: Assign the output values based on the comparison results
// We will use the following assignments:
assign gt = (a > b); // Step 4a: Assign gt to 1 if a is greater than b
assign eq = (a == b); // Step 4a: Assign eq to 1 if a is equal to b
assign lt = (a < b); // Step 4a: Assign lt to 1 if a is less than b

// Step 5: Ensure combinational logic
// We have ensured that the logic is purely combinational by using only logic expressions
// and not using any sequential elements such as registers or latches

endmodule