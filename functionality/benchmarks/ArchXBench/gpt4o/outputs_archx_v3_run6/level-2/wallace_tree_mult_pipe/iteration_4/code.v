// Define a Full Adder module for CSA
module full_adder (
    input a, b, cin,
    output sum, cout
);
    assign sum = a ^ b ^ cin;
    assign cout = (a & b) | (b & cin) | (a & cin);
endmodule

// Define a Half Adder module for CSA
module half_adder (
    input a, b,
    output sum, cout
);
    assign sum = a ^ b;
    assign cout = a & b;
endmodule

// Define the main module for Wallace Tree Multiplier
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

    // Declare registers and wires for storing partial products
    reg [WIDTH-1:0] partial_products [0:WIDTH-1];
    reg [2*WIDTH-1:0] sum, carry;
    reg [2*WIDTH-1:0] sum_next, carry_next;
    integer i, j;  // Use integer for loop iteration

    // Step 1: Partial Product Generation
    always @(*) begin
        for (i = 0; i < WIDTH; i = i + 1) begin
            for (j = 0; j < WIDTH; j = j + 1) begin
                partial_products[i][j] = a[i] & b[j];
            end
        end
    end

    // Step 2: CSA Tree Construction
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            sum <= 0;
            carry <= 0;
        end else if (valid_in) begin
            // Initialize sum and carry for the first level of CSA
            sum <= {partial_products[0], {WIDTH{1'b0}}}; // Corrected width for sum
            carry <= 0;

            // Perform Carry-Save Addition
            for (i = 1; i < WIDTH; i = i + 1) begin
                for (j = 0; j < WIDTH; j = j + 1) begin
                    // Ensure proper use of begin-end blocks
                    // Use full adder for the first level
                    if (i == 1) begin
                        full_adder fa (
                            .a(partial_products[i][j]),
                            .b(sum[j]),
                            .cin(carry[j]),
                            .sum(sum_next[j]),
                            .cout(carry_next[j])
                        );
                    end else begin
                        // Use half adder for subsequent levels
                        half_adder ha (
                            .a(partial_products[i][j]),
                            .b(sum[j]),
                            .sum(sum_next[j]),
                            .cout(carry_next[j])
                        );
                    end
                end

                // Update sum and carry for next stage
                sum <= sum_next;
                carry <= carry_next;
            end
        end
    end

    // Step 3: Final Carry-Propagate Adder (CPA)
    reg [2*WIDTH-1:0] cpa_sum, cpa_carry;
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            cpa_sum <= 0;
            cpa_carry <= 0;
        end else if (valid_in) begin
            {cpa_carry, cpa_sum} <= sum + carry; // Correct assignment for CPA
        end
    end

    // Step 4: Pipelining (if enabled)
    generate
        if (PIPELINED) begin
            reg [2*WIDTH-1:0] pipeline_reg;
            always @(posedge clk or posedge rst) begin
                if (rst) begin
                    pipeline_reg <= 0;
                    valid_out <= 0;
                end else begin
                    pipeline_reg <= cpa_sum;
                    valid_out <= valid_in;
                end
            end
            assign product = pipeline_reg;
        end else begin
            assign product = cpa_sum;
            assign valid_out = valid_in;
        end
    endgenerate

    // Step 5: Control Logic for done signal
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            done <= 0;
        end else begin
            done <= valid_out;
        end
    end
endmodule