// Step 1: Module Declaration
module TopModule(
    input x,  // Input port x
    input y,  // Input port y
    output z  // Output port z
);

// Step 2: Intermediate Signal Declaration
wire xor_result;  // Intermediate wire to hold the XOR result

// Step 3: Implement the Function Logic
assign xor_result = x ^ y;  // Perform XOR operation between x and y
assign z = xor_result & x;  // Perform AND operation with x and assign to z

// Step 4: End the Module
endmodule