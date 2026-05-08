// Define parameters for exponent width, mantissa width, and overall width
parameter WIDTH = 32; // Define the WIDTH parameter
parameter EXP_WIDTH = 8;
parameter MANT_WIDTH = WIDTH - EXP_WIDTH - 1; // Calculate MANT_WIDTH based on WIDTH

// Define a module for the floating point adder
module floating_point_adder #(
    parameter WIDTH = 32 // Define the WIDTH parameter with a default value
)(
    input clk,
    input rst,
    input [WIDTH-1:0] a,
    input [WIDTH-1:0] b,
    input [2:0] rnd_mode,
    output reg [WIDTH-1:0] sum,
    output reg [2:0] exception_flags
);

// Step 1: Define parameters and signals
reg [EXP_WIDTH-1:0] exp_a, exp_b; // exponents of the input numbers
reg [MANT_WIDTH-1:0] mant_a, mant_b; // significands of the input numbers
reg sign_a, sign_b; // signs of the input numbers
reg [WIDTH-1:0] result; // final result

// Step 2: Separate sign, exponent, and significand
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        // Initialize signals on reset
        exp_a <= 'd0;
        exp_b <= 'd0;
        mant_a <= 'd0;
        mant_b <= 'd0;
        sign_a <= 1'd0;
        sign_b <= 1'd0;
    end else begin
        // Extract sign, exponent, and significand from input signals
        sign_a <= a[WIDTH-1];
        sign_b <= b[WIDTH-1];
        exp_a <= a[WIDTH-2:WIDTH-EXP_WIDTH-1];
        exp_b <= b[WIDTH-2:WIDTH-EXP_WIDTH-1];
        mant_a <= a[WIDTH-EXP_WIDTH-2:0];
        mant_b <= b[WIDTH-EXP_WIDTH-2:0];
        
        // Check for NaN and infinity
        if (a[WIDTH-1:0] == {WIDTH{1'd1}} || b[WIDTH-1:0] == {WIDTH{1'd1}}) begin
            // Handle NaN and infinity
            result <= {WIDTH{1'd1}};
        end
    end
end

// Step 3: Exponent alignment
reg [MANT_WIDTH-1:0] aligned_mant_a, aligned_mant_b; // aligned significands
reg [EXP_WIDTH-1:0] diff_exp; // difference in exponents
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        // Initialize signals on reset
        aligned_mant_a <= 'd0;
        aligned_mant_b <= 'd0;
        diff_exp <= 'd0;
    end else begin
        // Calculate difference in exponents
        diff_exp <= exp_a - exp_b;
        
        // Align significands
        if (diff_exp > 0) begin
            // Shift mantissa of number with smaller exponent to the right
            aligned_mant_a <= mant_a;
            aligned_mant_b <= mant_b >> diff_exp;
        end else if (diff_exp < 0) begin
            // Shift mantissa of number with smaller exponent to the right
            aligned_mant_a <= mant_a >> -diff_exp;
            aligned_mant_b <= mant_b;
        end else begin
            // No shift needed
            aligned_mant_a <= mant_a;
            aligned_mant_b <= mant_b;
        end
    end
end

// Step 4: Significand addition
reg [MANT_WIDTH:0] sum_mant; // sum of aligned significands
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        // Initialize signal on reset
        sum_mant <= 'd0;
    end else begin
        // Calculate sum of aligned significands
        if (sign_a == sign_b) begin
            // Add significands
            sum_mant <= aligned_mant_a + aligned_mant_b;
        end else begin
            // Subtract significands
            sum_mant <= aligned_mant_a - aligned_mant_b;
        end
    end
end

// Step 5: Normalization
reg [MANT_WIDTH-1:0] normalized_sum_mant; // normalized sum
reg [EXP_WIDTH-1:0] normalized_exp; // normalized exponent
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        // Initialize signals on reset
        normalized_sum_mant <= 'd0;
        normalized_exp <= 'd0;
    end else begin
        // Normalize sum
        if (sum_mant[MANT_WIDTH]) begin
            // Shift sum to the right and increment exponent
            normalized_sum_mant <= sum_mant[MANT_WIDTH-1:0] >> 1;
            normalized_exp <= exp_a + 1'd1;
        end else begin
            // No shift needed
            normalized_sum_mant <= sum_mant[MANT_WIDTH-1:0];
            normalized_exp <= exp_a;
        end
    end
end

// Step 6: Rounding
reg [MANT_WIDTH-1:0] rounded_sum_mant; // rounded sum
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        // Initialize signal on reset
        rounded_sum_mant <= 'd0;
    end else begin
        // Round sum
        case (rnd_mode)
            3'd0: begin // round to nearest
                if (sum_mant[MANT_WIDTH]) begin
                    // Round up
                    rounded_sum_mant <= normalized_sum_mant + 1'd1;
                end else begin
                    // Round down
                    rounded_sum_mant <= normalized_sum_mant;
                end
            end
            3'd1: begin // round toward zero
                // Round down
                rounded_sum_mant <= normalized_sum_mant;
            end
            3'd2: begin // round toward positive infinity
                // Round up
                rounded_sum_mant <= normalized_sum_mant + 1'd1;
            end
            3'd3: begin // round toward negative infinity
                // Round down
                rounded_sum_mant <= normalized_sum_mant;
            end
            3'd4: begin // round to nearest even
                if (sum_mant[MANT_WIDTH]) begin
                    // Round up
                    rounded_sum_mant <= normalized_sum_mant + 1'd1;
                end else begin
                    // Round down
                    rounded_sum_mant <= normalized_sum_mant;
                end
            end
            default: begin
                // Handle invalid rounding mode
                rounded_sum_mant <= normalized_sum_mant;
            end
        endcase
    end
end

// Step 7: Exception detection
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        // Initialize signal on reset
        exception_flags <= 'd0;
    end else begin
        // Detect exceptions
        if (normalized_exp > {EXP_WIDTH{1'd1}} - 1'd1) begin
            exception_flags <= 3'd1; // overflow
        end else if (normalized_exp == 'd0) begin
            exception_flags <= 3'd2; // underflow
        end else if (a[WIDTH-1:0] == {WIDTH{1'd1}} || b[WIDTH-1:0] == {WIDTH{1'd1}}) begin
            exception_flags <= 3'd3; // invalid operation
        end else begin
            exception_flags <= 'd0;
        end
    end
end

// Step 8: Compute final result
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        // Initialize signal on reset
        result <= 'd0;
    end else begin
        // Combine sign, exponent, and significand to form final result
        result <= {sign_a, normalized_exp, rounded_sum_mant};
    end
end

// Step 9: Handle special cases
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        // Initialize signals on reset
        sum <= 'd0;
    end else begin
        // Handle special cases
        if (a[WIDTH-1:0] == 'd0 || b[WIDTH-1:0] == 'd0) begin
            sum <= 'd0;
        end else if (a[WIDTH-1:0] == {WIDTH{1'd1}} || b[WIDTH-1:0] == {WIDTH{1'd1}}) begin
            sum <= {WIDTH{1'd1}};
        end else if (a[WIDTH-1:0] == {WIDTH{1'd1}} && b[WIDTH-1:0] == {WIDTH{1'd1}}) begin
            // Handle case where both input numbers are NaN or infinity
            sum <= {WIDTH{1'd1}};
        end else begin
            sum <= result;
        end
    end
end

endmodule