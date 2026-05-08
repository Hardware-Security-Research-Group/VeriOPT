// Define the module radix2_div
module radix2_div(
    input clk,
    input rst,
    input [7:0] dividend,
    input [7:0] divisor,
    input sign,
    input opn_valid,
    output reg res_valid,
    input res_ready,
    output reg [15:0] result
);

// Step 1: Define parameters and registers
reg [15:0] SR; // Shift Register
reg [7:0] NEG_DIVISOR; // Negated absolute value of divisor
reg [3:0] cnt; // Counter
reg start_cnt; // Start of division process
reg res_valid_int; // Internal result validity

// Step 2: Implement operation start logic
// When opn_valid is high and res_valid is low, save the inputs dividend and divisor
always @(posedge clk or negedge rst) begin
    // Step 2a: Reset logic
    if (!rst) begin
        SR <= 0;
        NEG_DIVISOR <= 0;
        cnt <= 0;
        start_cnt <= 0;
        res_valid_int <= 0;
    end else if (opn_valid && !res_valid_int) begin
        // Step 2b: Check for division by zero
        if (divisor == 0) begin
            // Handle division by zero error
            $display("Error: Division by zero!");
        end else if (dividend == 0) begin
            // Handle division by zero error
            $display("Error: Dividend is zero!");
        end else begin
            // Step 2c: Initialize SR with dividend shifted left
            // Fix: Ensure that dividend is treated as a signed number
            if (sign) begin
                if (dividend[7]) begin
                    // Fix: Use 8'd1 to specify the width of the operand
                    SR <= {1'b1, ~(dividend) + 8'd1}; 
                end else begin
                    SR <= {1'b0, dividend};
                end
            end else begin
                SR <= {1'b0, dividend};
            end
            // Step 2d: Set NEG_DIVISOR to the negated absolute value of divisor
            if (divisor[7]) begin
                // Fix: Use 8'd1 to specify the width of the operand
                NEG_DIVISOR <= ~(divisor) + 8'd1; 
            end else begin
                NEG_DIVISOR <= divisor;
            end
            // Step 2e: Set cnt to 1 and start_cnt to 1 to begin the division process
            cnt <= 1;
            start_cnt <= 1;
        end
    end
end

// Step 3: Division process logic
// If start_cnt is high, perform the division steps
always @(posedge clk) begin
    if (start_cnt) begin
        // Step 3a: Check if the counter cnt has reached 8
        if (cnt == 8) begin
            // Step 3b: Division complete, clear cnt and start_cnt
            cnt <= 0;
            start_cnt <= 0;
            // Step 3c: Update SR with final remainder and quotient
            // Fix: Ensure that result is treated as a signed number
            if (sign) begin
                if (SR[15]) begin
                    // Fix: Use 8'd1 to specify the width of the operand
                    result <= {SR[15:8], ~(SR[7:0]) + 8'd1}; 
                end else begin
                    result <= {SR[15:8], SR[7:0]};
                end
            end else begin
                result <= {SR[15:8], SR[7:0]};
            end
        end else begin
            // Step 3d: Increment cnt
            cnt <= cnt + 1;
            // Step 3e: Compute subtraction and update SR
            if (SR[15] == 1) begin // Borrow
                SR <= {1, SR[15:1]} + NEG_DIVISOR;
            end else begin
                SR <= {0, SR[15:1]} - NEG_DIVISOR;
            end
        end
    end
end

// Step 4: Manage result validity
// Based on the reset signal, the counter, and whether the result has been consumed
always @(posedge clk or negedge rst) begin
    // Step 4a: Reset logic
    if (!rst) begin
        res_valid <= 0;
        res_valid_int <= 0;
    end else if (cnt == 8 && start_cnt) begin
        // Step 4b: Set res_valid high when division is complete
        res_valid <= 1;
        res_valid_int <= 1;
    end else if (res_ready) begin
        // Step 4c: Reset res_valid when result is consumed
        res_valid <= 0;
        res_valid_int <= 0;
    end
end

// Step 5: Output result
// The final result is a 16-bit value containing the remainder in the upper 8 bits and the quotient in the lower 8 bits
// This step is already handled in the division process logic

// Step 6: Implement signed and unsigned division logic
// Based on the sign input, determine whether to perform signed or unsigned division
// Fix: Ensure that dividend and divisor are treated as signed numbers
// This step is already handled in the division process logic

endmodule