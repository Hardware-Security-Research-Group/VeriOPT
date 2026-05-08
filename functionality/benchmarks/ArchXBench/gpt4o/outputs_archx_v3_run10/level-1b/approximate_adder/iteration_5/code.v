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
    wire [WIDTH-APPROX_WIDTH-1:0] upper_exact; // Correct width for upper part
    wire [WIDTH-APPROX_WIDTH:0] carry; // Carry for ripple carry adder

    // Initialize the first carry to 0
    assign carry[0] = 1'b0; // Initial carry-in is 0

    // Generate ripple carry adder for the upper part
    genvar i;
    generate
        for (i = APPROX_WIDTH; i < WIDTH; i = i + 1) begin : upper_adder
            if (i == APPROX_WIDTH) begin
                // First bit in upper part uses initial carry-in
                full_adder fa (
                    .a(a[i]),
                    .b(b[i]),
                    .cin(carry[0]), // Initial carry-in is 0
                    .sum(upper_exact[i-APPROX_WIDTH]),
                    .cout(carry[i-APPROX_WIDTH+1])
                );
            end else begin
                // Subsequent bits use carry-out from previous full adder
                full_adder fa (
                    .a(a[i]),
                    .b(b[i]),
                    .cin(carry[i-APPROX_WIDTH]),
                    .sum(upper_exact[i-APPROX_WIDTH]),
                    .cout(carry[i-APPROX_WIDTH+1])
                );
            end
        end
    endgenerate

    // Step 4: Output Assignment
    // Combine lower and upper parts to form the complete sum
    assign sum = {upper_exact, lower_approx};

    // Added Documentation: Define Acceptable Error Range
    // This module is designed for approximate computing. The lower bits use OR logic
    // which introduces approximation and potential deviation from exact results.
    // Acceptable error ranges should be defined based on specific application requirements.
    // Considerations for hybrid design approaches can be explored if current error margins
    // exceed acceptable limits for your application.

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