// Module: Approximate Lower-Part OR Adder (LOA)
// Design Name: approx_loa_adder

module approx_loa #(
    parameter WIDTH = 16,        // Total bit width of the operands
    parameter APPROX_WIDTH = 8   // Number of lower bits to approximate using OR
) (
    input [WIDTH-1:0] a,         // Operand A
    input [WIDTH-1:0] b,         // Operand B
    output [WIDTH-1:0] sum       // Approximate sum output
);

    // Step 2: Lower Part Approximation
    // Use bitwise OR for the lower APPROX_WIDTH bits
    wire [APPROX_WIDTH-1:0] lower_approx; 
    assign lower_approx = a[APPROX_WIDTH-1:0] | b[APPROX_WIDTH-1:0];

    // Step 3: Upper Part Exact Addition
    // Use full adder logic for the upper bits; no carry propagation from lower part
    wire [WIDTH-APPROX_WIDTH:0] upper_exact; // Extra bit for carry out
    wire carry_in = 1'b0; // Initial carry-in for upper part addition

    // Generate ripple carry adder for the upper part
    genvar i;
    generate
        for (i = APPROX_WIDTH; i < WIDTH; i = i + 1) begin : upper_adder
            if (i == APPROX_WIDTH) begin
                // First bit in upper part uses initial carry-in
                full_adder fa (
                    .a(a[i]),
                    .b(b[i]),
                    .cin(carry_in),
                    .sum(upper_exact[i-APPROX_WIDTH]),
                    .cout(upper_exact[i-APPROX_WIDTH+1])
                );
            end else begin
                // Subsequent bits use carry-out from previous full adder
                full_adder fa (
                    .a(a[i]),
                    .b(b[i]),
                    .cin(upper_exact[i-APPROX_WIDTH]),
                    .sum(upper_exact[i-APPROX_WIDTH]),
                    .cout(upper_exact[i-APPROX_WIDTH+1])
                );
            end
        end
    endgenerate

    // Step 4: Output Assignment
    // Combine lower and upper parts to form the complete sum
    assign sum = {upper_exact[WIDTH-APPROX_WIDTH-1:0], lower_approx};

endmodule

// Full Adder Module
module full_adder(
    input a,
    input b,
    input cin,
    output sum,
    output cout
);
    assign sum = a ^ b ^ cin;   // Sum calculation
    assign cout = (a & b) | (b & cin) | (a & cin); // Carry-out calculation
endmodule