// Step 1: Define the module and its ports
module adder_pipe_64bit(
    input clk,
    input rst_n,
    input i_en,
    input [63:0] adda,
    input [63:0] addb,
    output reg [64:0] result,
    output reg o_en
);

// Step 2: Define the internal registers and signals
reg [63:0] stage1_adda; // Register to store input operand A
reg [63:0] stage1_addb; // Register to store input operand B
reg stage1_i_en; // Register to store input enable signal
reg [63:0] sum; // Register to store sum value
reg [63:0] carry; // Register to store carry value

// Step 3: Implement the pipeline stages
always @(posedge clk or negedge rst_n) begin
    // Step 3a: Implement the first pipeline stage to store the input operands and the input enable signal
    if (!rst_n) begin
        stage1_adda <= 64'd0;
        stage1_addb <= 64'd0;
        stage1_i_en <= 1'b0;
    end else if (i_en) begin
        stage1_adda <= adda;
        stage1_addb <= addb;
        stage1_i_en <= 1'b1;
    end else begin
        stage1_adda <= stage1_adda;
        stage1_addb <= stage1_addb;
        stage1_i_en <= stage1_i_en;
    end
end

// Step 4: Implement the ripple carry adder
reg [63:0] temp_sum; // Temporary sum register
reg [63:0] temp_carry; // Temporary carry register
always @(posedge clk or negedge rst_n) begin
    // Step 4a: Initialize sum and carry values
    if (!rst_n) begin
        sum <= 64'd0;
        carry <= 64'd0;
    end else if (stage1_i_en) begin
        // Step 4b: Implement the ripple carry adder
        temp_sum <= stage1_adda;
        temp_carry <= 64'd0;
        for (int i = 0; i < 64; i++) begin
            // Step 4c: Calculate the sum and carry for each bit position
            if (i == 0) begin
                temp_sum[i] <= stage1_adda[i] ^ stage1_addb[i];
                temp_carry[i] <= stage1_adda[i] & stage1_addb[i];
            end else begin
                temp_sum[i] <= stage1_adda[i] ^ stage1_addb[i] ^ temp_carry[i-1];
                temp_carry[i] <= (stage1_adda[i] & stage1_addb[i]) | (stage1_adda[i] & temp_carry[i-1]) | (stage1_addb[i] & temp_carry[i-1]);
            end
        end
        sum <= temp_sum;
        carry <= temp_carry;
    end else begin
        sum <= sum;
        carry <= carry;
    end
end

// Step 5: Implement the output enable signal
always @(posedge clk or negedge rst_n) begin
    // Step 5a: Implement the output enable signal to indicate the availability of the result
    if (!rst_n) begin
        o_en <= 1'b0;
    end else if (stage1_i_en) begin
        o_en <= 1'b1;
    end else begin
        o_en <= o_en;
    end
end

// Step 6: Implement the result output
always @(posedge clk or negedge rst_n) begin
    // Step 6a: Implement the result output to store the final sum value
    if (!rst_n) begin
        result <= 65'd0;
    end else if (o_en) begin
        // Step 6b: Add the sum and carry values to get the final result
        result <= {1'b0, sum} + {65'd1, carry};
    end else begin
        result <= result;
    end
end

// Fix 1: Remove parameterization from the module definition
// Removed the parameterization from the module definition to fix the error
// The module definition now looks like this: module adder_pipe_64bit(...)

// Fix 2: Remove parameterization from the instantiation
// Note: This fix should be applied in the testbench, not in the module code
// The corrected instantiation in the testbench should look like this:
// adder_pipe_64bit u_pip_add64 (
//  .clk (CLK),
//  .rst_n (RST),
//  .i_en (i_en),
//  .adda (PLUS_A),
//  .addb (PLUS_B),
//  .result (SUM_OUT),
//  .o_en (o_en)
// );

endmodule