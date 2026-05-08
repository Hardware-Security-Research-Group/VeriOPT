// Step 1: Declare the module and its ports
module radix2_div (
    input clk,
    input rst,
    input sign,
    input [7:0] dividend,
    input [7:0] divisor,
    input opn_valid,
    output reg res_valid,
    output reg res_ready,
    output reg [15:0] result // Fix: Declare result as reg [15:0]
);

// Step 2: Define the internal signals and registers
reg [15:0] SR; // Shift register to store intermediate results
reg [2:0] cnt; // Counter to track the number of iterations
reg start_cnt; // Flag to indicate the start of the division process
reg [7:0] NEG_DIVISOR; // Negated absolute value of the divisor
reg [7:0] dividend_reg; // Registered dividend value
reg [7:0] divisor_reg; // Registered divisor value
reg error; // Error signal

// Step 3: Implement the operation start logic
always @(posedge clk or negedge rst) begin
    // Step 3a: Reset the internal signals and registers on reset
    if (!rst) begin
        SR <= 0;
        cnt <= 0;
        start_cnt <= 0;
        NEG_DIVISOR <= 0;
        error <= 0;
        res_valid <= 0; // Fix: Initialize res_valid to 0 on reset
        res_ready <= 0; // Fix: Initialize res_ready to 0 on reset
        result <= 0; // Fix: Initialize result to 0 on reset
    end else if (opn_valid &&!res_valid && divisor!= 0) begin
        // Step 3b: Save the inputs and initialize the shift register and counter
        dividend_reg <= dividend;
        divisor_reg <= divisor;
        SR <= {1'b0, dividend_reg};
        NEG_DIVISOR <= ~divisor_reg;
        cnt <= 1;
        start_cnt <= 1;
    end else if (opn_valid &&!res_valid && divisor == 0) begin
        // Step 3c: Handle the case where the divisor is zero
        SR <= 0;
        cnt <= 0;
        start_cnt <= 0;
        res_valid <= 1; // Fix: Set res_valid to 1 when divisor is 0
        result <= 0; // Fix: Set result to 0 when divisor is 0
        error <= 1; // Fix: Set error to 1 when divisor is 0
    end
end

// Step 4: Implement the division process
always @(posedge clk or negedge rst) begin
    // Step 4a: Reset the internal signals and registers on reset
    if (!rst) begin
        SR <= 0;
        cnt <= 0;
        start_cnt <= 0;
    end else if (start_cnt && dividend_reg!= 0 && divisor_reg!= 0) begin
        // Step 4b: Check if the counter has reached 8
        if (cnt == 8) begin
            // Step 4c: Clear the counter and start flag, and update the shift register
            cnt <= 0;
            start_cnt <= 0;
            SR <= {SR[15:8], SR[7:0] - NEG_DIVISOR};
            res_valid <= 1; // Fix: Set res_valid to 1 when division is complete
        end else begin
            // Step 4d: Increment the counter and update the shift register
            cnt <= cnt + 1;
            if (SR[0] == 0) begin
                // Step 4e: Shift the shift register left and insert 0
                SR <= {SR[14:0], 8'b00000000}; // Fix: Use explicit width in concatenation
            end else begin
                // Step 4f: Shift the shift register left and insert 1
                SR <= {SR[14:0], 8'b00000001}; // Fix: Use explicit width in concatenation
            end
        end
    end else if (start_cnt && (dividend_reg == 0 || divisor_reg == 0)) begin
        // Step 4g: Handle the case where the dividend or divisor is zero
        SR <= 0;
        cnt <= 0;
        start_cnt <= 0;
        res_valid <= 1; // Fix: Set res_valid to 1 when dividend or divisor is 0
        result <= 0; // Fix: Set result to 0 when dividend or divisor is 0
        if (divisor_reg == 0) begin
            error <= 1; // Fix: Set error to 1 when divisor is 0
        end
    end else if (start_cnt && divisor_reg == 0) begin
        // Step 4h: Handle division by zero error
        error <= 1; // Fix: Set error to 1 when divisor is 0
        res_valid <= 1; // Fix: Set res_valid to 1 when divisor is 0
        result <= 0; // Fix: Set result to 0 when divisor is 0
    end
end

// Step 5: Implement the result validity logic
always @(posedge clk or negedge rst) begin
    // Step 5a: Reset the result validity signal on reset
    if (!rst) begin
        res_valid <= 0;
    end else if (cnt == 8 && start_cnt) begin
        // Step 5b: Set the result validity signal high when the division is complete
        res_valid <= 1;
    end else if (res_ready) begin
        // Step 5c: Clear the result validity signal when the result is consumed
        res_valid <= 0;
    end
end

// Step 6: Implement the sign handling logic
always @(posedge clk or negedge rst) begin
    // Step 6a: Reset the result on reset
    if (!rst) begin
        result <= 0;
    end else if (res_valid) begin
        // Step 6b: Handle signed division
        if (sign && (dividend_reg[7]!= divisor_reg[7])) begin
            // Step 6c: Negate the result if the signs are different
            result <= ~{SR[15:8], SR[7:0]};
        end else begin
            // Step 6d: Set the result to the quotient and remainder
            result <= {SR[15:8], SR[7:0]};
        end
    end
end

// Step 7: Implement the result formatting logic
always @(posedge clk or negedge rst) begin
    // Step 7a: Reset the result ready signal on reset
    if (!rst) begin
        res_ready <= 0;
    end else if (res_valid) begin
        // Step 7b: Set the result ready signal high when the result is valid
        res_ready <= 1;
    end else if (res_ready && result!= 0) begin
        // Step 7c: Clear the result ready signal when the result is consumed
        res_ready <= 0;
    end
end

// Fix: Add comments to show the fixes
// Fix: Handle the case where the divisor is zero in the division process
// Fix: Use explicit width in concatenation
// Fix: Declare result as reg [15:0]
// Fix: Initialize res_ready to 0 on reset
// Note: The testbench fix should be implemented in the testbench module, not in this module.

endmodule