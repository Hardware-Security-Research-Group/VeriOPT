module full_adder (
    input a, b, cin,
    output sum, cout
);
    // Full adder logic: compute sum and carry-out
    assign {cout, sum} = a + b + cin;  // Correct binary addition for sum and carry
endmodule

module half_adder (
    input a, b,
    output sum, cout
);
    // Half adder logic: compute sum and carry-out
    assign sum = a ^ b;  // XOR for sum
    assign cout = a & b;  // AND for carry-out
endmodule

module wallace_tree_mult #(
    parameter WIDTH = 16,
    parameter PIPELINED = 1
) (
    input clk,
    input rst,
    input [WIDTH-1:0] a,
    input [WIDTH-1:0] b,
    input valid_in,
    output reg [2*WIDTH-1:0] product,
    output reg valid_out,
    output reg done
);

// Step 1: Partial Product Generation
// Array to store partial products
reg [WIDTH-1:0] partial_products[0:WIDTH-1];

integer i, j;
always @(*) begin
    // Generate partial products by ANDing bits of a and b
    for (i = 0; i < WIDTH; i = i + 1) begin
        for (j = 0; j < WIDTH; j = j + 1) begin
            partial_products[i][j] = a[i] & b[j];  // AND operation for partial products
        end
    end
end

// Step 2: Carry-Save Adder Tree
reg [2*WIDTH-1:0] sum, carry;
reg [2*WIDTH-1:0] temp_sum, temp_carry;

always @(*) begin
    sum = 0;
    carry = 0;

    // Implement the CSA tree logic using full and half adders
    for (i = 0; i < WIDTH; i = i + 1) begin
        for (j = 0; j < WIDTH; j = j + 1) begin
            if (j < WIDTH-1) begin
                // Use full adders for most bit positions
                full_adder fa (
                    .a(partial_products[i][j]),
                    .b(sum[j]),
                    .cin(carry[j]),
                    .sum(temp_sum[j]),
                    .cout(temp_carry[j+1])
                );
            end else begin
                // Use half adder for the last bit position
                half_adder ha (
                    .a(partial_products[i][j]),
                    .b(sum[j]),
                    .sum(temp_sum[j]),
                    .cout(temp_carry[j+1])
                );
            end
        end
        // Update the sum and carry for the next level
        sum = temp_sum;
        carry = temp_carry;
    end
end

// Step 3: Final Carry-Propagate Adder
reg [2*WIDTH-1:0] cpa_result;

always @(*) begin
    // Add the final operands using a carry-propagate adder
    cpa_result = sum + carry;  // Final addition to get the result
end

// Step 4: Control Logic
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Reset logic for control signals
        valid_out <= 0;
        product <= 0;
        done <= 0;
    end else if (valid_in) begin
        // Handle valid input and produce output
        valid_out <= 1;
        product <= cpa_result;
        done <= 1;
    end else begin
        valid_out <= 0;
        done <= 0;
    end
end

endmodule