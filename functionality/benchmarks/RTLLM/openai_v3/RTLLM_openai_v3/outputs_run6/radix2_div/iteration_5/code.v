`timescale 1ns/1ns

module radix2_div (
    input clk,
    input rst,
    input sign,
    input [7:0] dividend,
    input [7:0] divisor,
    input opn_valid,
    output reg res_valid,
    output reg [15:0] result
);

    // Parameters
    parameter WIDTH = 8;
    parameter RESULT_WIDTH = 16;
    
    // Internal Registers and Wires
    reg [WIDTH-1:0] dividend_reg, divisor_reg;
    reg [RESULT_WIDTH-1:0] SR;
    reg [WIDTH:0] NEG_DIVISOR;
    reg [3:0] cnt;
    reg start_cnt;
    reg res_valid_reg;
    reg [WIDTH:0] subtraction_result;  // Changed to reg to allow assignment
    reg carry_out;  // Changed to reg to allow assignment
    
    // 2's Complement Helper Function
    function [WIDTH:0] twos_complement;
        input [WIDTH-1:0] value;
        begin
            twos_complement = {1'b0, ~value} + 1'b1;
        end
    endfunction
    
    // Step 2: Input Latch
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            dividend_reg <= 0;
            divisor_reg <= 0;
            start_cnt <= 0;
            res_valid_reg <= 0;
        end else if (opn_valid && !res_valid_reg) begin
            dividend_reg <= dividend;
            divisor_reg <= divisor;
            start_cnt <= 1;
            // Step 3: Shift Register Initialization
            SR <= {9'b0, dividend};
            // Step 4: Negated Divisor Calculation
            NEG_DIVISOR <= twos_complement(divisor);
            // Step 5: Counter and Start Control
            cnt <= 1;
        end
    end
    
    // Step 6: Division Process (Main Logic)
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            SR <= 0;
            cnt <= 0;
            start_cnt <= 0;
            res_valid_reg <= 0;
        end else if (start_cnt) begin
            if (cnt == 4'd8) begin
                // Division complete
                res_valid_reg <= 1;
                start_cnt <= 0;
                cnt <= 0;
            end else begin
                // Subtraction and Multiplexing
                subtraction_result = SR[15:7] + NEG_DIVISOR; // Add since NEG_DIVISOR is already negative
                carry_out = ~subtraction_result[WIDTH];
                SR <= {subtraction_result[WIDTH-1:0], SR[6:0], carry_out};
                cnt <= cnt + 1;
            end
        end
    end
    
    // Step 7: Result Validity Management
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            res_valid <= 0;
        end else if (res_valid_reg && !opn_valid) begin
            res_valid <= 1;
        end else begin
            res_valid <= 0;
        end
    end
    
    // Step 8: Output Assignments
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            result <= 0;
        end else if (res_valid_reg) begin
            result <= SR;
        end
    end

endmodule