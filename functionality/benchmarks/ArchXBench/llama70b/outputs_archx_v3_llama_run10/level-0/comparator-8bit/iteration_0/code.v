// Step 1: Define the comparator_4bit module
module comparator_4bit(input [3:0] a, input [3:0] b, output gt, output eq, output lt);
  // Implementation of the 4-bit comparator
  assign gt = (a > b);
  assign eq = (a == b);
  assign lt = (a < b);
endmodule

// Step 2: Define the comparator_8bit module
module comparator_8bit(input [7:0] a, input [7:0] b, output gt, output eq, output lt);
  // Step 2: Instantiate two comparator_4bit modules
  wire msb_gt, msb_eq, msb_lt;
  wire lsb_gt, lsb_eq, lsb_lt;
  
  // Instantiate the MSBs comparator_4bit module
  comparator_4bit msb_comp(
    .a(a[7:4]),  // Upper 4 bits of input a
    .b(b[7:4]),  // Upper 4 bits of input b
    .gt(msb_gt), // MSBs greater than
    .eq(msb_eq), // MSBs equal
    .lt(msb_lt)  // MSBs less than
  );
  
  // Instantiate the LSBs comparator_4bit module
  comparator_4bit lsb_comp(
    .a(a[3:0]),  // Lower 4 bits of input a
    .b(b[3:0]),  // Lower 4 bits of input b
    .gt(lsb_gt), // LSBs greater than
    .eq(lsb_eq), // LSBs equal
    .lt(lsb_lt)  // LSBs less than
  );
  
  // Step 3: Compare the MSBs
  // Step 4: Compare the LSBs (if MSBs are equal)
  // Step 5: Combine the results
  // Step 6: Assign the final output
  assign gt = (msb_gt) || (msb_eq && lsb_gt); // Final greater than output
  assign eq = (msb_eq && lsb_eq); // Final equal output
  assign lt = (msb_lt) || (msb_eq && lsb_lt); // Final less than output
endmodule