`timescale 1ns/1ps

// Helper Module: Carry-Save Adder (CSA)
module carry_save_adder #(
    parameter WIDTH = 16 // Parameter to define the width of the adder
)(
    input [WIDTH-1:0] a,    // Input A
    input [WIDTH-1:0] b,    // Input B
    input [WIDTH-1:0] cin,  // Carry-in
    output [WIDTH-1:0] sum, // Sum output
    output [WIDTH-1:0] carry // Carry output
);
    // Implement sum and carry logic
    assign sum = a ^ b ^ cin; // Sum output of CSA
    assign carry = (a & b) | (b & cin) | (cin & a); // Carry output of CSA
endmodule

// Helper Module: Ripple Carry Adder (RCA)
module ripple_carry_adder #(
    parameter WIDTH = 16 // Parameter to define the width of the adder
)(
    input [WIDTH-1:0] a,     // Input A
    input [WIDTH-1:0] b,     // Input B
    output [WIDTH-1:0] sum,  // Sum output
    output carry_out         // Carry output
);
    // Implement ripple carry adder logic
    assign {carry_out, sum} = a + b; // Simple ripple carry adder
endmodule

// Main Module: Pipelined Dadda Multiplier
module dadda_mult #(
    parameter WIDTH = 16,     // Bit width of the operands
    parameter PIPELINED = 1   // Number of pipeline stages
) (
    input clk,                // Clock signal
    input rst,                // Reset signal
    input [WIDTH-1:0] a,      // Operand A
    input [WIDTH-1:0] b,      // Operand B
    input valid_in,           // Input valid signal
    output reg [2*WIDTH-1:0] product,  // Product output
    output reg valid_out,     // Output valid signal
    output reg done           // Done signal
);

    // Step 1: Partial Product Generation
    reg [WIDTH-1:0] partial_products[WIDTH-1:0];
    integer i, j;
    always @(*) begin
        for (i = 0; i < WIDTH; i = i + 1) begin
            for (j = 0; j < WIDTH; j = j + 1) begin
                partial_products[i][j] = a[i] & b[j]; // Generate partial products
            end
        end
    end

    // Step 2: Dadda Reduction Stages
    reg [WIDTH-1:0] stage_results[0:WIDTH-1];
    reg [WIDTH-1:0] carry_results[0:WIDTH-1];
    wire [WIDTH-1:0] sum_wire[0:WIDTH-1];
    wire [WIDTH-1:0] carry_wire[0:WIDTH-1];
    
    // Initialize stage and carry results
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            for (i = 0; i < WIDTH; i = i + 1) begin
                stage_results[i] <= 0;
                carry_results[i] <= 0;
            end
        end
    end

    // Instantiate CSAs for reduction stages
    generate
        genvar k;
        for (k = 0; k < WIDTH; k = k + 1) begin : csa_stages
            carry_save_adder #(WIDTH) csa (
                .a(partial_products[k]),
                .b(stage_results[k]),
                .cin(carry_results[k]),
                .sum(sum_wire[k]),
                .carry(carry_wire[k])
            );
        end
    endgenerate

    // Step 3: Final Summation using Ripple Carry Adder
    reg [2*WIDTH-1:0] final_sum;
    wire [WIDTH-1:0] rca_sum;
    wire rca_carry_out;

    // Instantiate RCA for final summation
    ripple_carry_adder #(WIDTH) rca (
        .a(sum_wire[WIDTH-1]), // Use the last sum in the wire array
        .b({carry_wire[WIDTH-1], 1'b0}), // Align carry for addition
        .sum(rca_sum),
        .carry_out(rca_carry_out)
    );

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            final_sum <= 0; // Initialize final_sum on reset
        end else begin
            final_sum <= {rca_carry_out, rca_sum}; // Correct assignment of final sum
        end
    end

    // Step 4: Output Valid Signal
    reg [PIPELINED:0] valid_pipeline;
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            valid_pipeline <= 0; // Initialize valid_pipeline on reset
        end else begin
            valid_pipeline[0] <= valid_in;
            for (i = 1; i <= PIPELINED; i = i + 1) begin
                valid_pipeline[i] <= valid_pipeline[i-1];
            end
        end
    end

    // Step 5: Reset and Clocking
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            product <= 0; // Initialize product register on reset
            valid_out <= 0; // Initialize valid_out on reset
            done <= 0; // Initialize done signal on reset
        end else begin
            product <= final_sum; // Assign final sum to product
            valid_out <= valid_pipeline[PIPELINED]; // Assign valid out signal
            done <= valid_pipeline[PIPELINED]; // Assign done signal
        end
    end

endmodule