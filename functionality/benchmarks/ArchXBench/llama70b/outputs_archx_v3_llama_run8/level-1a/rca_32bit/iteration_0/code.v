// Step 1: Define Parameters
module full_adder(
    input a, 
    input b, 
    input cin, 
    output sum, 
    output cout
);
    // Step 3: Design a Full Adder Unit
    assign sum = a ^ b ^ cin;
    assign cout = (a & b) | (a & cin) | (b & cin);
endmodule

// Step 2: Declare Registers and Wires
module rca_32bit(
    input  [31:0] a, 
    input  [31:0] b, 
    input         cin, 
    output [31:0] sum, 
    output        cout
);
    // Step 4: Implement Ripple Carry Logic
    wire [31:0] carry;

    // Step 5: Assign Inputs and Outputs
    // Instantiate full adder units for each bit
    genvar i;
    generate
        for (i = 0; i < 32; i = i + 1) begin
            // For the first bit, cin is the carry-in
            if (i == 0) begin
                full_adder fa(
                    .a(a[i]), 
                    .b(b[i]), 
                    .cin(cin), 
                    .sum(sum[i]), 
                    .cout(carry[i])
                );
            end else begin
                // For subsequent bits, the carry-in is the carry-out of the previous bit
                full_adder fa(
                    .a(a[i]), 
                    .b(b[i]), 
                    .cin(carry[i-1]), 
                    .sum(sum[i]), 
                    .cout(carry[i])
                );
            end
        end
    endgenerate

    // The final carry-out is the cout of the last full adder unit
    assign cout = carry[31];
endmodule