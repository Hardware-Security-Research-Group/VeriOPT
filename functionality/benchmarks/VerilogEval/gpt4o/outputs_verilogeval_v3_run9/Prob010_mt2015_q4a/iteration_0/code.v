// Module Declaration
module TopModule (
    input x,       // Step 1: Input port x
    input y,       // Step 1: Input port y
    output z       // Step 1: Output port z
);

// Internal Wire Declaration
wire xor_result;  // Step 2: Declare an internal wire to store the result of x ^ y

// XOR Operation
assign xor_result = x ^ y;  // Step 2: Perform XOR operation on inputs x and y

// AND Operation and Output Assignment
assign z = xor_result & x;  // Step 3 and 4: Perform AND operation with xor_result and x, then assign to output z

endmodule