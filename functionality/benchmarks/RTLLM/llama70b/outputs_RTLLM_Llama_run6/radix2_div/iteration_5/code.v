module radix2_div(
    input clk,
    input rst,
    input sign,
    input [7:0] dividend,
    input [7:0] divisor,
    input opn_valid,
    output reg res_valid,
    input res_ready,
    output reg [15:0] result
);

// Step 1: Declare registers and variables
reg [7:0] dividend_reg; // Register to hold the dividend
reg [7:0] divisor_reg; // Register to hold the divisor
reg [15:0] SR; // Shift register to hold the dividend and quotient
reg [7:0] NEG_DIVISOR; // Variable to hold the negated absolute value of the divisor
reg [3:0] cnt; // Counter to keep track of the division steps
reg start_cnt; // Flag to indicate the start of the division process
reg [15:0] result_reg; // Register to hold the final result

// Step 2 & 3: Operation start logic
always @(posedge clk or negedge rst) begin
    // Step 2: Initialize registers and variables on reset
    if (~rst) begin
        dividend_reg <= 8'd0; // Initialize dividend register to 0
        divisor_reg <= 8'd0; // Initialize divisor register to 0
        SR <= 16'd0; // Initialize shift register to 0
        NEG_DIVISOR <= 8'd0; // Initialize NEG_DIVISOR to 0
        cnt <= 4'd0; // Initialize counter to 0
        start_cnt <= 1'b0; // Initialize start_cnt flag to 0
        res_valid <= 1'b0; // Initialize res_valid flag to 0 // Fix: Initialize res_valid to 0 on reset
    end else if (opn_valid && ~res_valid) begin
        // Step 3: Save inputs and initialize variables when opn_valid is high and res_valid is low
        dividend_reg <= dividend; // Save dividend input
        divisor_reg <= divisor; // Save divisor input
        if (divisor_reg == 8'd0) begin
            // Handle division by zero // Fix: Check for division by zero
            result_reg <= 16'd0; // Set result to zero
            res_valid <= 1'b1; // Set res_valid flag to 1
        end else begin
            SR <= {1'b0, dividend_reg}; // Initialize shift register with dividend shifted left by one bit
            NEG_DIVISOR <= ~divisor_reg + 1'b1; // Calculate negated absolute value of divisor
            cnt <= 1; // Initialize counter to 1
            start_cnt <= 1'b1; // Set start_cnt flag to 1
        end
    end
end

// Step 4: Division process logic
always @(posedge clk) begin
    if (start_cnt) begin
        // Check if division is complete
        if (cnt == 8) begin
            // Step 4a: Finalize result when division is complete
            result_reg <= {SR[15:8], SR[7:0]}; // Finalize result with remainder and quotient
            res_valid <= 1'b1; // Set res_valid flag to 1 // Fix: Set res_valid to 1 when result is valid
            cnt <= 4'd0; // Reset counter to 0
            start_cnt <= 1'b0; // Reset start_cnt flag to 0
        end else begin
            // Step 4b: Perform subtraction and update SR
            reg [15:0] temp; // Temporary variable to hold subtraction result
            temp <= SR - {NEG_DIVISOR, 8'd0}; // Perform subtraction
            if (temp[15]) begin // Check for carry-out
                SR <= {1'b1, temp[14:0]}; // Update SR with carry-out
            end else begin
                SR <= {1'b0, temp[14:0]}; // Update SR without carry-out
            end
            cnt <= cnt + 1; // Increment counter
        end
    end
    result <= result_reg; // Assign result directly // Fix: Assign result directly
end

// Step 5: Result validity logic
always @(posedge clk or negedge rst) begin
    if (~rst) begin
        res_valid <= 1'b0; // Reset res_valid to 0 on reset // Fix: Initialize res_valid to 0 on reset
    end else if (res_valid && res_ready) begin
        if (res_ready) begin
            res_valid <= 1'b0; // Clear res_valid when result is consumed and res_ready is high // Fix: Clear res_valid when result is consumed
        end
    end else if (~opn_valid && res_valid) begin
        res_valid <= 1'b0; // Clear res_valid when opn_valid is low // Fix: Clear res_valid when opn_valid is low
    end
end

endmodule