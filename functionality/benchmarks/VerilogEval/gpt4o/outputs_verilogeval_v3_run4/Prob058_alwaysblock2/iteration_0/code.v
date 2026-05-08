module TopModule (
    input clk,
    input a,
    input b,
    output out_assign,
    output reg out_always_comb,
    output reg out_always_ff
);

// Step 2: Implement XOR using an Assign Statement
// 2a. Use the assign statement to perform the XOR operation on inputs a and b
assign out_assign = a ^ b; // 2b. Assign the result to the output port out_assign

// Step 3: Implement XOR using a Combinational Always Block
// 3a. Declare a reg type variable for storing the result of the XOR operation, which will be assigned to out_always_comb
// Note: Already declared as a reg type in the output port declaration

// 3b. Implement a combinational always block that performs the XOR operation on inputs a and b
always @(*) begin
    out_always_comb = a ^ b; // 3c. Assign the result to the out_always_comb register
end

// Step 4: Implement XOR using a Clocked Always Block
// 4a. Declare a reg type variable for storing the result of the XOR operation, which will be assigned to out_always_ff
// Note: Already declared as a reg type in the output port declaration

// 4b. Implement a clocked always block (sensitive to the positive edge of clk) to perform the XOR operation on inputs a and b
always @(posedge clk) begin
    out_always_ff <= a ^ b; // 4c. Assign the result to the out_always_ff register
end

endmodule