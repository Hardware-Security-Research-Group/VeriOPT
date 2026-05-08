// Step 1: Declare the module named 'TopModule'
module TopModule(
    input in1,  // Step 2: Define input port 'in1'
    input in2,  // Step 2: Define input port 'in2'
    output out  // Step 2: Define output port 'out'
);

// Step 3: Implement the NOR logic using an assign statement
assign out = ~(in1 | in2);

// Step 4: End the module
endmodule