// Define a module for the radix-2 divider
module radix2_div(
    input clk,
    input rst,
    input [7:0] dividend,
    input [7:0] divisor,
    input sign,
    input opn_valid,
    input res_ready, // Fix 1: Add res_ready port to the module
    output res_valid,
    output [15:0] result
);

// Define parameters for the module
parameter WIDTH = 8;
parameter RESULT_WIDTH = 16;

// Define registers to store the dividend, divisor, remainder, quotient, and other temporary values
reg [WIDTH-1:0] dividend_reg;
reg [WIDTH-1:0] divisor_reg;
reg [RESULT_WIDTH-1:0] result_reg;
reg [WIDTH-1:0] remainder_reg;
reg [WIDTH-1:0] quotient_reg;
reg [WIDTH:0] shift_reg;
reg [WIDTH:0] neg_divisor;
reg [2:0] cnt;
reg start_cnt;
reg res_valid_reg;

// Define a timeout counter to prevent the simulation from running indefinitely
reg [31:0] timeout_counter = 0;

// Implementation step 1: Operation start
// When opn_valid is high and res_valid is low, the module saves the inputs dividend and divisor
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        // Reset and initialization
        // Fix 2: Properly handle the reset condition
        dividend_reg <= 0;
        divisor_reg <= 0;
        result_reg <= 0;
        remainder_reg <= 0;
        quotient_reg <= 0;
        shift_reg <= 0;
        neg_divisor <= 0;
        cnt <= 0;
        start_cnt <= 0;
        res_valid_reg <= 0;
        timeout_counter <= 0; // Reset the timeout counter
    end else if (opn_valid && !res_valid_reg) begin
        // Save the inputs dividend and divisor
        // Check if the divisor is zero
        if (divisor == 0) begin
            // If the divisor is zero, set the quotient and remainder to undefined and stop the division process
            // Fix 3: Handle division by zero
            quotient_reg <= 'x;
            remainder_reg <= 'x;
            res_valid_reg <= 1;
        end else if (dividend == 0) begin
            // If the dividend is zero, set the quotient to zero and the remainder to zero
            quotient_reg <= 0;
            remainder_reg <= 0;
            res_valid_reg <= 1;
        end else begin
            // If the divisor and dividend are not zero, initialize the shift register SR
            // Implementation step 2: Initialize the shift register SR with the absolute value of the dividend shifted left by one bit
            dividend_reg <= dividend;
            divisor_reg <= divisor;
            // Implementation step 3: Set NEG_DIVISOR to the negated absolute value of the divisor
            // Check if the divisor is greater than the dividend
            if (divisor > dividend) begin
                // If the divisor is greater than the dividend, set the quotient to zero and the remainder to the dividend
                quotient_reg <= 0;
                remainder_reg <= dividend;
                res_valid_reg <= 1;
            end else begin
                // If the divisor is not greater than the dividend, set NEG_DIVISOR
                neg_divisor <= {~divisor_reg[7], divisor_reg[6:0]};
                // Implementation step 4: Set the counter cnt to 1 and start_cnt to 1 to begin the division process
                cnt <= 1;
                start_cnt <= 1;
                // Check if the sign input is high (signed division)
                if (sign) begin
                    // If the sign input is high, check if the dividend and divisor are negative
                    if (dividend_reg[7] && divisor_reg[7]) begin
                        // If both the dividend and divisor are negative, perform unsigned division
                        shift_reg <= {1'b0, dividend_reg};
                    end else if (dividend_reg[7] && !divisor_reg[7]) begin
                        // If the dividend is negative and the divisor is positive, perform signed division
                        // Fix 4: Specify the width of the expression
                        shift_reg <= {1'b1, ~dividend_reg + 8'd1}; // Fix: Added width specification
                    end else if (!dividend_reg[7] && divisor_reg[7]) begin
                        // If the dividend is positive and the divisor is negative, perform signed division
                        shift_reg <= {1'b0, dividend_reg};
                    end else begin
                        // If both the dividend and divisor are positive, perform unsigned division
                        shift_reg <= {1'b0, dividend_reg};
                    end
                end else begin
                    // If the sign input is low, perform unsigned division
                    shift_reg <= {1'b0, dividend_reg};
                end
            end
        end
    end else if (start_cnt) begin
        // Implementation step 5: Division process
        // If the counter cnt has reached 8 (most significant bit of cnt is set), the division is complete
        if (cnt == 8) begin
            // Implementation step 6: Clear cnt and start_cnt
            cnt <= 0;
            start_cnt <= 0;
            // Implementation step 7: Update the shift register SR with the final remainder and quotient
            result_reg <= {remainder_reg, quotient_reg};
            res_valid_reg <= 1;
        end else begin
            // Implementation step 8: Update the shift register SR based on the subtraction result
            reg [WIDTH:0] temp;
            temp <= shift_reg - neg_divisor;
            if (temp[WIDTH]) begin
                // If the result is negative, set the quotient and remainder accordingly
                quotient_reg <= quotient_reg + 1;
                shift_reg <= {1'b0, shift_reg[WIDTH-1:1]} + 1;
            end else begin
                // If the result is not negative, update the shift register SR
                shift_reg <= temp;
                quotient_reg <= quotient_reg + 1;
            end
            // Implementation step 9: Increment the counter cnt
            cnt <= cnt + 1;
        end
    end else if (res_valid_reg && res_ready) begin
        // Implementation step 10: Result validity
        // Manage res_valid based on the reset signal, the counter, and whether the result has been consumed
        res_valid_reg <= 0; // Fix: Clear res_valid_reg when res_ready is high
    end else if (!res_valid_reg && !opn_valid) begin
        // Fix: Clear res_valid_reg when opn_valid is low and res_valid_reg is low
        res_valid_reg <= 0;
    end
end

// Increment the timeout counter every clock cycle
always @(posedge clk) begin
    timeout_counter <= timeout_counter + 1;
    if (timeout_counter > 1000) begin
        // If the timeout counter reaches 1000, display a timeout error and finish the simulation
        $display("Timeout error");
        $finish;
    end
end

// Check for overflow and underflow conditions
always @(posedge clk) begin
    if (quotient_reg > 8'd255) begin
        // If the quotient overflows, set it to the maximum value
        quotient_reg <= 8'd255;
    end else if (quotient_reg < 8'd0) begin
        // If the quotient underflows, set it to the minimum value
        quotient_reg <= 8'd0;
    end
end

// Fix: Add a condition to stop the division process when the divisor is zero
always @(posedge clk) begin
    if (divisor == 0) begin
        // If the divisor is zero, stop the division process
        start_cnt <= 0;
    end
end

// Implementation step 11: Output the result
assign res_valid = res_valid_reg;
assign result = result_reg;

endmodule