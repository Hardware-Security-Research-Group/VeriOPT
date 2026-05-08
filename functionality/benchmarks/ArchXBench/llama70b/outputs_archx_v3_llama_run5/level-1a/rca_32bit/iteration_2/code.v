// Define the full_adder module
module full_adder (
    input  a,
    input  b,
    input  cin,
    output sum,
    output cout
);
    // Implement the full adder logic
    assign sum = a ^ b ^ cin; // sum output
    assign cout = (a & b) | (a & cin) | (b & cin); // carry-out output
endmodule

// Define the rca_32bit module
module rca_32bit (
    input  [31:0] a,
    input  [31:0] b,
    input         cin,
    output [31:0] sum,
    output        cout
);
    // Define a wire array to hold the carry-out signals
    wire [31:1] carry_out; // FIX: Changed the size of carry_out to 31:1
    // Initialize the first carry-out signal to the input cin
    assign carry_out[1] = cin; // carry-in for the first full adder unit

    // Instantiate 32 full adder units
    genvar i;
    generate
        for (i = 0; i < 32; i = i + 1) begin
            // Instantiate a full adder unit for each bit position
            full_adder fa (
                .a(a[i]), 
                .b(b[i]), 
                .cin(i == 0 ? cin : carry_out[i]), // FIX: Changed carry_out[i-1] to carry_out[i]
                .sum(sum[i]), 
                .cout(carry_out[i+1]) // FIX: Changed carry_out[i] to carry_out[i+1]
            );
        end
    endgenerate

    // Connect the cout signal to the carry-out signal of the last full adder unit
    assign cout = carry_out[32]; // FIX: Changed carry_out[31] to carry_out[32]

endmodule