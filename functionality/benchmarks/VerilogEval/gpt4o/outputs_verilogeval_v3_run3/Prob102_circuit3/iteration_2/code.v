module TopModule (
    input a,     // Input a
    input b,     // Input b
    input c,     // Input c
    input d,     // Input d
    output q     // Output q
);

// Fix: Correct Logic Implementation
// Calculate intermediate signals based on conditions

// Signal for b and d being 1
wire bd = b && d;

// Signal for c being 1 and d being 0
wire c_nd = c && !d;

// Signal for a and d being 1
wire ad = a && d;

// Fix: Assign the Output
// Use OR logic to combine the intermediate signals and assign the result to q
assign q = bd || c_nd || ad;

endmodule