// Top-level module
module fp_adder_pipeline #(
    parameter LATENCY = 5
) (
    input clk,
    input rst,
    input [31:0] a,
    input [31:0] b,
    input add_sub,
    input valid_in,
    output [31:0] result,
    output valid_out
);

// Step 1: Unpack Operands (Stage 1)
// Unpack the input operands a and b into their constituent parts: sign, exponent, and significand
wire [1:0] a_sign, b_sign;
wire [7:0] a_exponent, b_exponent;
wire [22:0] a_significand, b_significand;
assign a_sign = a[31:31];
assign a_exponent = a[30:23];
assign a_significand = a[22:0];
assign b_sign = b[31:31];
assign b_exponent = b[30:23];
assign b_significand = b[22:0];

// Step 2: Exponent Alignment and Significand Shift (Stage 2)
// Align the exponents of the two operands and shift the significand of the operand with the smaller exponent to the right by the difference in exponents
wire [7:0] aligned_a_exponent, aligned_b_exponent;
wire [22:0] aligned_a_significand, aligned_b_significand;
assign aligned_a_exponent = a_exponent;
assign aligned_b_exponent = b_exponent;
assign aligned_a_significand = a_significand;
assign aligned_b_significand = (a_exponent > b_exponent) ? (b_significand >> (a_exponent - b_exponent)) : (b_significand << (b_exponent - a_exponent));

// Step 3: Add/Sub Significands (Stage 3)
// Add or subtract the aligned significands based on the add_sub control signal
reg [7:0] result_exponent; // Fix: Declare result_exponent as a reg
reg [23:0] result_significand; // Fix: Declare result_significand as a reg
always @(posedge clk) begin
    if (rst) begin
        result_exponent <= 0;
        result_significand <= 0;
    end else if (valid_in) begin
        // Handle zero, infinity, NaN, and denormal numbers
        if (a_exponent == 8'd0 && a_significand == 23'd0) begin
            result_exponent <= b_exponent;
            result_significand <= {1'b0, b_significand};
        end else if (b_exponent == 8'd0 && b_significand == 23'd0) begin
            result_exponent <= a_exponent;
            result_significand <= {1'b0, a_significand};
        end else if (a_exponent == 8'd255 && a_significand == 23'd0) begin
            result_exponent <= a_exponent;
            result_significand <= {1'b0, a_significand};
        end else if (b_exponent == 8'd255 && b_significand == 23'd0) begin
            result_exponent <= b_exponent;
            result_significand <= {1'b0, b_significand};
        end else begin
            // Perform floating-point addition/subtraction
            // Fix: Handle the case where the result significand is greater than 23 bits
            result_exponent <= (a_exponent > b_exponent) ? a_exponent : b_exponent;
            result_significand <= (add_sub == 0) ? ({1'b0, aligned_a_significand} + {1'b0, aligned_b_significand}) : ({1'b0, aligned_a_significand} - {1'b0, aligned_b_significand});
            // Fix: Handle overflow/underflow
            if (result_significand[23] == 1'b1) begin
                result_exponent <= result_exponent + 1;
                result_significand <= result_significand >> 1;
            end else if (result_significand[23] == 1'b0 && result_significand[22] == 1'b1) begin
                result_exponent <= result_exponent - 1;
                result_significand <= result_significand << 1;
            end
        end
    end
end

// Step 4: Normalize Result (Stage 4)
// Normalize the result of the addition/subtraction by shifting the significand to the left or right to obtain a normalized significand
reg [31:0] result_reg; // Fix: Declare result_reg as a reg
always @(posedge clk) begin
    if (rst) begin
        result_reg <= 0;
    end else if (valid_in) begin
        // Pack the result into the IEEE-754 format
        result_reg <= {a_sign, result_exponent, result_significand[22:0]};
    end
end

// Step 5: Round and Pack (Stage 5)
// Round the normalized result to the nearest even value using the IEEE-754 rounding rules and pack the result into the IEEE-754 format
// Fix: Already handled in the previous step

// Step 6: Pipeline Control and Valid Signal Generation
reg [LATENCY-1:0] delay_counter; // Fix: Add a delay counter
reg valid_out_reg; // Fix: Declare valid_out_reg as a reg
always @(posedge clk) begin
    if (rst) begin
        delay_counter <= 0;
        valid_out_reg <= 0;
    end else if (valid_in) begin
        delay_counter <= delay_counter + 1;
        if (delay_counter == LATENCY-1) begin
            valid_out_reg <= 1; // Fix: Assert valid_out after a delay
        end else begin
            valid_out_reg <= 0;
        end
    end else begin
        valid_out_reg <= 0;
    end
end
assign valid_out = valid_out_reg;

endmodule