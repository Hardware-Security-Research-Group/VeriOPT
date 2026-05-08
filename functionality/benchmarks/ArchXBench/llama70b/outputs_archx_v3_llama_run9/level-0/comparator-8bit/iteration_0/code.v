// Step 1: Define the 4-bit comparator module
module comparator_4bit(input [3:0] a, input [3:0] b, output gt, output eq, output lt);
  // Compare the 4-bit inputs a and b
  assign gt = (a > b);
  assign eq = (a == b);
  assign lt = (a < b);
endmodule

// Step 2: Define the 8-bit comparator module
module comparator_8bit(input [7:0] a, input [7:0] b, output gt, output eq, output lt);
  // Step 3: Compare the MSBs
  wire msb_gt;
  wire msb_eq;
  wire msb_lt;
  comparator_4bit msb_comp(.a(a[7:4]), .b(b[7:4]), .gt(msb_gt), .eq(msb_eq), .lt(msb_lt));
  
  // Step 4: Compare the LSBs if MSBs are equal
  wire lsb_gt;
  wire lsb_eq;
  wire lsb_lt;
  comparator_4bit lsb_comp(.a(a[3:0]), .b(b[3:0]), .gt(lsb_gt), .eq(lsb_eq), .lt(lsb_lt));
  
  // Step 5: Combine the results
  assign gt = (msb_gt) || (msb_eq && lsb_gt);
  assign eq = msb_eq && lsb_eq;
  assign lt = (msb_lt) || (msb_eq && lsb_lt);
endmodule