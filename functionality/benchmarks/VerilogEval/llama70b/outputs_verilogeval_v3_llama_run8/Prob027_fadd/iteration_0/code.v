// Step 1: Define the module interface
module TopModule(
    input a, 
    input b, 
    input cin, 
    output cout, 
    output sum
);

// Step 2: Determine the logic for the full adder (no code needed for this step)

// Step 3: Implement the sum logic
// The sum is calculated as a XOR b XOR cin
assign sum = a ^ b ^ cin; // Implementation of Step 3: sum logic

// Step 4: Implement the carry-out logic
// The carry-out is calculated as (a AND b) OR (a AND cin) OR (b AND cin)
assign cout = (a & b) | (a & cin) | (b & cin); // Implementation of Step 4: carry-out logic

// Step 5: Combine the logic into a single module (already done in the above steps)

endmodule