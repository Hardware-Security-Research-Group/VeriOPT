// Step 1: Define the floating-point adder module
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

// Step 2: Unpack operands (Stage 1)
// Unpack the input operands into their components (sign, exponent, significand)
reg [31:0] a_unpacked, b_unpacked; // unpacked input operands
reg [7:0] a_exponent, b_exponent; // exponents of the input operands
reg [22:0] a_significand, b_significand; // significands of the input operands
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        // Initialize the unpacked operands
        a_unpacked <= 0;
        b_unpacked <= 0;
    end else begin
        // Unpack the input operands
        a_unpacked <= a;
        b_unpacked <= b;
        
        // Extract the exponents and significands
        a_exponent <= a_unpacked[30:23];
        b_exponent <= b_unpacked[30:23];
        a_significand <= a_unpacked[22:0];
        b_significand <= b_unpacked[22:0];
    end
end

// Step 3: Exponent alignment and significand shift (Stage 2)
// Align the significands based on the exponents
reg [22:0] result_significand; // significand of the result
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        // Initialize the result significand
        result_significand <= 0;
    end else begin
        // Align the significands based on the exponents
        if (a_exponent > b_exponent) begin
            result_significand <= a_significand;
        end else if (a_exponent < b_exponent) begin
            result_significand <= b_significand;
        end else begin
            result_significand <= a_significand + b_significand;
        end
    end
end

// Step 4: Add/sub significands (Stage 3)
// Perform the addition or subtraction based on the control signal add_sub
reg [22:0] result_add_sub; // result of the addition or subtraction
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        // Initialize the result of the addition or subtraction
        result_add_sub <= 0;
    end else begin
        // Perform the addition or subtraction
        if (add_sub) begin
            result_add_sub <= result_significand - b_significand;
        end else begin
            result_add_sub <= result_significand + b_significand;
        end
    end
end

// Step 5: Normalize result (Stage 4)
// Normalize the result
reg [7:0] result_exponent; // exponent of the result
reg [22:0] result_normalized; // normalized result
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        // Initialize the exponent and normalized result
        result_exponent <= 0;
        result_normalized <= 0;
    end else begin
        // Normalize the result
        result_exponent <= a_exponent;
        result_normalized <= result_add_sub;
    end
end

// Step 6: Round and pack into IEEE-754 format (Stage 5)
// Pack the result into IEEE-754 format
reg [31:0] result_packed; // packed result
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        // Initialize the packed result
        result_packed <= 0;
    end else begin
        // Pack the result into IEEE-754 format
        result_packed <= {result_exponent, result_normalized};
    end
end

// Step 7: Implement pipeline registers and valid signals
// Implement the pipeline registers and valid signals
reg [LATENCY-1:0] valid_pipeline; // valid signal pipeline
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        // Initialize the pipeline registers
        valid_pipeline <= 0;
    end else begin
        // Update the pipeline registers
        valid_pipeline <= {valid_pipeline[LATENCY-2:0], valid_in};
    end
end

// Step 8: Implement detection logic for special cases
// Detect special cases (NaN, infinity, zero, overflow, underflow)
reg zero_input, equal_exponents, overflow, underflow, inexact_result; // detection signals
reg nan_input, inf_input; // NaN and infinity detection signals
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        // Initialize the detection signals
        zero_input <= 0;
        equal_exponents <= 0;
        overflow <= 0;
        underflow <= 0;
        inexact_result <= 0;
        nan_input <= 0;
        inf_input <= 0;
    end else begin
        // Detect special cases
        zero_input <= (a_unpacked == 0) || (b_unpacked == 0);
        equal_exponents <= (a_exponent == b_exponent);
        overflow <= (result_exponent > 255);
        underflow <= (result_exponent < 1);
        inexact_result <= (result_normalized != result_add_sub);
        nan_input <= (a_unpacked[30:23] == 8'hFF) && (a_unpacked[22:0] != 0);
        inf_input <= (a_unpacked[30:23] == 8'hFF) && (a_unpacked[22:0] == 0);
    end
end

// Step 9: Implement optional features (if desired)
// Implement optional features (rounding modes, overflow handling)
reg [1:0] rounding_mode; // rounding mode
reg overflow_handling; // overflow handling
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        // Initialize the rounding mode and overflow handling
        rounding_mode <= 0;
        overflow_handling <= 0;
    end else begin
        // Implement the rounding modes and overflow handling
        case (rounding_mode)
            2'b00: // round-to-nearest-even
                result_packed <= {result_exponent, result_normalized};
            2'b01: // round-to-zero
                result_packed <= {result_exponent, 0};
            2'b10: // round-to-infinity
                result_packed <= {result_exponent, 23'h7FFFFF};
            default: // round-to-nearest-even
                result_packed <= {result_exponent, result_normalized};
        endcase
        
        if (overflow_handling) begin
            // Handle overflow
            result_packed <= {8'hFF, 23'h7FFFFF};
        end
    end
end

// Step 10: Assemble the pipeline
// Assemble the pipeline
assign valid_out = valid_pipeline[LATENCY-1];
assign result <= result_packed;

endmodule

// Helper module for unpacking operands
module unpack_operands(
    input [31:0] operand,
    output [7:0] exponent,
    output [22:0] significand
);
    assign exponent = operand[30:23];
    assign significand = operand[22:0];
endmodule

// Helper module for packing result
module pack_result(
    input [7:0] exponent,
    input [22:0] significand,
    output [31:0] result
);
    assign result = {exponent, significand};
endmodule