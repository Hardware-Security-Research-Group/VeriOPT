module TopModule(
    input clk,
    input a,
    input b,
    output reg out_assign, // declare out_assign as reg
    output reg out_always_comb, // declare out_always_comb as reg
    output reg out_always_ff
);

// Step 1: Declare the module and its ports
// (already done in the module declaration)

// Step 2: Implement the XOR gate using an assign statement
// Implementing the XOR gate using an assign statement
assign out_assign = a ^ b; // out_assign will be the XOR of a and b

// Step 3: Implement the XOR gate using a combinational always block
// Implementing the XOR gate using a combinational always block
always @(*) begin // combinational always block
    // out_always_comb will be the XOR of a and b
    out_always_comb = a ^ b; 
end

// Step 4: Implement the XOR gate using a clocked always block
// Implementing the XOR gate using a clocked always block
reg temp; // temporary register to hold the XOR of a and b
always @(posedge clk) begin // clocked always block
    // calculating the XOR of a and b and storing it in temp
    temp = a ^ b;
    // assigning the value of temp to out_always_ff on the next clock cycle
    out_always_ff <= temp;
end

// Step 5: Combine the three implementations
// (already done by including all the implementation steps in the module)

// Fix: declare out_assign and out_always_comb as reg
// This is because they are being assigned values in always blocks

endmodule