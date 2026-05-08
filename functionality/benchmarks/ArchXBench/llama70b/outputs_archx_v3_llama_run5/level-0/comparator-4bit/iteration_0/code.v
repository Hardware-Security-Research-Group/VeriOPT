// Step 1: Determine the logic for comparing two 4-bit numbers
// Here, we define the comparator_4bit module
module comparator_4bit(input [3:0] a, input [3:0] b, output gt, output eq, output lt);

  // Step 2: Define the logic for the greater than (gt) output
  // We compare the bits of a and b from most significant to least significant
  wire a_gt_b;
  assign a_gt_b = (a[3] & ~b[3]) | 
                  (a[3] & b[3] & (a[2] & ~b[2])) | 
                  (a[3] & b[3] & a[2] & b[2] & (a[1] & ~b[1])) | 
                  (a[3] & b[3] & a[2] & b[2] & a[1] & b[1] & (a[0] & ~b[0]));

  // Step 3: Define the logic for the equal (eq) output
  // We use an XOR operation to compare the bits of a and b
  wire a_eq_b;
  assign a_eq_b = ~(a[3] ^ b[3]) & ~(a[2] ^ b[2]) & ~(a[1] ^ b[1]) & ~(a[0] ^ b[0]);

  // Step 4: Define the logic for the less than (lt) output
  // We use the same approach as for the gt output, but with the opposite comparison
  wire a_lt_b;
  assign a_lt_b = (b[3] & ~a[3]) | 
                  (b[3] & a[3] & (b[2] & ~a[2])) | 
                  (b[3] & a[3] & b[2] & a[2] & (b[1] & ~a[1])) | 
                  (b[3] & a[3] & b[2] & a[2] & b[1] & a[1] & (b[0] & ~a[0]));

  // Step 5: Ensure the outputs are mutually exclusive
  // We assign the outputs gt, eq, and lt based on the computed values
  assign gt = a_gt_b;
  assign eq = a_eq_b;
  assign lt = a_lt_b;

  // Step 6: Implement the comparator logic in Verilog
  // The above assignments implement the comparator logic in Verilog

endmodule