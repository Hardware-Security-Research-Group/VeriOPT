// Step 1: Declare the module TopModule with input ports a, b, cin, and output ports cout and sum.
module TopModule(
    input a, 
    input b, 
    input cin, 
    output cout, 
    output sum
);

// Step 2: Implement the sum logic using the XOR operator.
// The sum of a full adder is calculated by XORing the inputs a, b, and cin.
reg sum_reg;
always @(*) begin
    // Step 2: Calculate the sum by XORing a, b, and cin.
    sum_reg = a ^ b ^ cin;
end

// Step 3: Implement the carry-out logic using the AND and OR operators.
// The carry-out of a full adder is calculated by checking if at least two of the inputs a, b, and cin are 1.
reg cout_reg;
always @(*) begin
    // Step 3: Calculate the carry-out by checking if at least two of the inputs a, b, and cin are 1.
    cout_reg = (a & b) | (a & cin) | (b & cin);
end

// Step 4: Assign the calculated sum and carry-out values to the output ports.
assign sum = sum_reg; // Assign the calculated sum to the output port sum.
assign cout = cout_reg; // Assign the calculated carry-out to the output port cout.

endmodule