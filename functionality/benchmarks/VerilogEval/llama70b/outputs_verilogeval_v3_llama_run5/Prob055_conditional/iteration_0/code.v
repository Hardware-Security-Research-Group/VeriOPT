// Step 1: Declare the module and its ports
module TopModule (
    input [7:0] a,  // input port a
    input [7:0] b,  // input port b
    input [7:0] c,  // input port c
    input [7:0] d,  // input port d
    output [7:0] min  // output port min
);

// Step 2: Determine the minimum value
// Compare a and b
wire [7:0] min_ab;  // intermediate result for min(a, b)
assign min_ab = (a < b) ? a : b;  // implementation of min(a, b)

// Compare min_ab and c
wire [7:0] min_abc;  // intermediate result for min(a, b, c)
assign min_abc = (min_ab < c) ? min_ab : c;  // implementation of min(a, b, c)

// Compare min_abc and d
// Step 3: Assign the minimum value to the output port
assign min = (min_abc < d) ? min_abc : d;  // implementation of min(a, b, c, d)

// Step 4: Handle ties (implicitly handled by comparison operators)

endmodule