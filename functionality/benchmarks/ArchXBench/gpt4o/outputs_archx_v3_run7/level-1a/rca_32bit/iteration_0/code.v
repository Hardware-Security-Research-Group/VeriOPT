module rca_32bit (
    input  [31:0] a,     // First 32-bit operand
    input  [31:0] b,     // Second 32-bit operand
    input         cin,   // Carry-in bit (1-bit)
    output [31:0] sum,   // 32-bit sum output
    output        cout   // Carry-out bit (1-bit)
);

    // Step 2: Declare an internal wire to hold carry for each adder stage
    wire [31:0] carry; 

    // Step 3: Instantiate 32 full adders using a generate loop
    genvar i;
    generate
        for (i = 0; i < 32; i = i + 1) begin : full_adder_stage
            if (i == 0) begin
                // Step 3a: First stage uses cin as initial carry-in
                full_adder FA (
                    .a(a[i]),
                    .b(b[i]),
                    .cin(cin),         // Initial carry-in
                    .sum(sum[i]),
                    .cout(carry[i])    // Propagate carry to next stage
                );
            end else begin
                // Step 3b: Subsequent stages use the carry from the previous stage
                full_adder FA (
                    .a(a[i]),
                    .b(b[i]),
                    .cin(carry[i-1]),  // Carry from previous stage
                    .sum(sum[i]),
                    .cout(carry[i])    // Propagate carry to next stage
                );
            end
        end
    endgenerate

    // Step 4: Assign the final carry-out
    assign cout = carry[31];

endmodule

// Step 5: Full Adder Logic
module full_adder (
    input  a,      // Single bit from first operand
    input  b,      // Single bit from second operand
    input  cin,    // Carry-in bit
    output sum,    // Sum output for the current bit
    output cout    // Carry-out bit for the next stage
);
    // Full adder sum and carry-out logic
    assign sum = a ^ b ^ cin;               // XOR for sum calculation
    assign cout = (a & b) | (b & cin) | (a & cin); // OR-AND logic for carry-out
endmodule