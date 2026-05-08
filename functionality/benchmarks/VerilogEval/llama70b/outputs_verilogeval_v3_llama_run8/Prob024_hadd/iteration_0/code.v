// Step 1: Define the module and ports
module TopModule(
    input a,
    input b,
    output sum,
    output cout
);

// Step 2: Implement the half adder logic
// The sum bit is calculated as the XOR of a and b
// The carry-out bit is calculated as the AND of a and b
// Step 3: Write the Verilog code for the half adder
// Step 4: Assign the calculated values to the output ports
// All the steps are combined into the following two lines
assign sum = a ^ b; // Implementing the sum logic as per half adder
assign cout = a & b; // Implementing the carry-out logic as per half adder

endmodule