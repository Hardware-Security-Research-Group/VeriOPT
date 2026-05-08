// Step 1: Declare Module and Ports
module comparator_4bit(
    input [3:0] a,   // First 4-bit input
    input [3:0] b,   // Second 4-bit input
    output gt,       // Output '1' if a > b
    output eq,       // Output '1' if a == b
    output lt        // Output '1' if a < b
);

    // Step 2: Implement Combinational Logic

    // Step 2a: Implement bit-by-bit comparison logic
    wire [3:0] a_gt_b, a_lt_b, a_eq_b;

    // Compare each bit starting from MSB to LSB
    assign a_gt_b[3] = a[3] & ~b[3];
    assign a_lt_b[3] = ~a[3] & b[3];
    assign a_eq_b[3] = ~(a[3] ^ b[3]);
    
    assign a_gt_b[2] = a_eq_b[3] & (a[2] & ~b[2]);
    assign a_lt_b[2] = a_eq_b[3] & (~a[2] & b[2]);
    assign a_eq_b[2] = a_eq_b[3] & ~(a[2] ^ b[2]);
    
    assign a_gt_b[1] = a_eq_b[2] & (a[1] & ~b[1]);
    assign a_lt_b[1] = a_eq_b[2] & (~a[1] & b[1]);
    assign a_eq_b[1] = a_eq_b[2] & ~(a[1] ^ b[1]);
    
    assign a_gt_b[0] = a_eq_b[1] & (a[0] & ~b[0]);
    assign a_lt_b[0] = a_eq_b[1] & (~a[0] & b[0]);
    assign a_eq_b[0] = a_eq_b[1] & ~(a[0] ^ b[0]);

    // Step 2b: Determine if a is greater than b
    assign gt = a_gt_b[3] | a_gt_b[2] | a_gt_b[1] | a_gt_b[0];

    // Step 2c: Determine if a is less than b
    assign lt = a_lt_b[3] | a_lt_b[2] | a_lt_b[1] | a_lt_b[0];

    // Step 2d: Determine if a is equal to b
    assign eq = a_eq_b[0];

    // Step 3: Ensure Outputs are Mutually Exclusive
    // This section is inherently handled by the logic since gt, lt, eq are mutually exclusive by definition.

    // Step 4: Finalize and Validate
    // The design is purely combinational, with no sequential elements.
    
endmodule