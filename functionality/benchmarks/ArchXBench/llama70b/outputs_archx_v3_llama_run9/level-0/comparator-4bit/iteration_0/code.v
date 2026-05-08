module comparator_4bit(input [3:0] a, input [3:0] b, output gt, output eq, output lt);

// Step 1: Module Declaration
// Declare the module with specified inputs and outputs
// Step 1a: Define the module name and port list
// Step 1b: Specify the input ports a and b with widths 4 bits each
// Step 1c: Specify the output ports gt, eq, and lt with widths 1 bit each

// Step 2: Combinational Logic
// Implement the combinational logic to compare the two 4-bit inputs a and b
// Step 2a: Determine the conditions for a > b, a == b, and a < b using logical expressions
assign gt = (a[3] > b[3]) || (a[3] == b[3] && a[2] > b[2]) || (a[3] == b[3] && a[2] == b[2] && a[1] > b[1]) || (a[3] == b[3] && a[2] == b[2] && a[1] == b[1] && a[0] > b[0]);
assign eq = (a[3] == b[3]) && (a[2] == b[2]) && (a[1] == b[1]) && (a[0] == b[0]);
assign lt = (a[3] < b[3]) || (a[3] == b[3] && a[2] < b[2]) || (a[3] == b[3] && a[2] == b[2] && a[1] < b[1]) || (a[3] == b[3] && a[2] == b[2] && a[1] == b[1] && a[0] < b[0]);

// Step 3: Mutual Exclusivity
// Ensure that the output ports gt, eq, and lt are mutually exclusive
// Since we are using assign statements, the outputs will be mutually exclusive by default

// Step 4: Logic Implementation
// Implement the logic using either logical expressions or a case structure
// We have chosen to use logical expressions in this implementation

// Step 5: Output Assignment
// Assign the output values to the corresponding ports
// This has been done in the assign statements above

endmodule