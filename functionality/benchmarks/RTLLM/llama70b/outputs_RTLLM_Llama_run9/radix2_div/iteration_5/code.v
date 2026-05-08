module radix2_div (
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

// Step 1: Module Declaration and Parameter Definition
// Module radix2_div is declared with the specified input and output ports

// Step 2: Signal Declaration and Initialization
reg [7:0] SR; // Shift register to hold the dividend
reg [7:0] NEG_DIVISOR; // Negated divisor
reg [2:0] cnt; // Counter to track the number of iterations
reg start_cnt; // Flag to start the division process
reg [7:0] dividend_reg; // Registered dividend
reg [7:0] divisor_reg; // Registered divisor
reg [7:0] quotient; // Quotient
reg [7:0] remainder; // Remainder

// Step 3: Operation Start
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        // Initialize signals with default values
        SR <= 0;
        NEG_DIVISOR <= 0;
        cnt <= 0;
        start_cnt <= 0;
        res_valid <= 0;
        result <= 0;
    end else if (opn_valid && !res_valid) begin
        // Save the inputs dividend and divisor
        dividend_reg <= dividend;
        divisor_reg <= divisor;
        
        // Check for divisor zero
        if (divisor_reg == 0) begin
            // Handle division by zero error
            result <= 0;
            res_valid <= 1;
        end else if (dividend_reg == 0) begin
            // Handle dividend zero
            result <= 0;
            res_valid <= 1;
        end else begin
            // Initialize the shift register SR with the absolute value of the dividend shifted left by one bit
            SR <= {1'b0, dividend_reg};
            
            // Set NEG_DIVISOR to the negated absolute value of the divisor
            if (sign) begin
                // Fix: handle negative dividend and divisor
                if (dividend_reg[7] && divisor_reg[7]) begin
                    // Both dividend and divisor are negative
                    NEG_DIVISOR <= ~divisor_reg + 8'd1;
                end else if (dividend_reg[7]) begin
                    // Dividend is negative, divisor is positive
                    NEG_DIVISOR <= divisor_reg;
                end else if (divisor_reg[7]) begin
                    // Dividend is positive, divisor is negative
                    NEG_DIVISOR <= ~divisor_reg + 8'd1;
                end else begin
                    // Both dividend and divisor are positive
                    NEG_DIVISOR <= divisor_reg;
                end
            end else begin
                NEG_DIVISOR <= divisor_reg;
            end
            
            // Set the counter cnt to 1 and start_cnt to 1
            cnt <= 1;
            start_cnt <= 1;
        end
    end
end

// Step 4: Division Process
always @(posedge clk) begin
    if (start_cnt) begin
        if (cnt == 8) begin
            // Division is complete, clear cnt and start_cnt
            cnt <= 0;
            start_cnt <= 0;
            
            // Calculate the quotient and remainder
            remainder <= SR[7:0];
            quotient <= SR[7:4];
            if (sign && dividend_reg[7] && !divisor_reg[7]) begin
                // Dividend is negative, divisor is positive
                quotient <= ~quotient + 8'd1;
            end else if (sign && !dividend_reg[7] && divisor_reg[7]) begin
                // Dividend is positive, divisor is negative
                quotient <= ~quotient + 8'd1;
            end
        end else begin
            // Increment the counter cnt
            cnt <= cnt + 1;
            
            // Compute the subtraction of NEG_DIVISOR
            if (SR >= NEG_DIVISOR) begin
                SR <= SR - NEG_DIVISOR;
                SR <= {1'b1, SR[7:1]};
            end else begin
                SR <= {SR[7:1], 0};
            end
        end
    end
end

// Step 5: Result Validity
always @(posedge clk) begin
    if (cnt == 0 && start_cnt == 0) begin
        // Set res_valid to 1 when the division is complete and the result is ready
        res_valid <= 1;
    end else if (res_ready) begin
        // Clear res_valid when the result is consumed
        res_valid <= 0;
    end
end

// Step 6: Output Assignment
always @(posedge clk) begin
    if (res_valid) begin
        // Assign the result to the output port result
        // Fix: handle negative dividend and divisor
        if (sign && dividend_reg[7] && divisor_reg[7]) begin
            // Both dividend and divisor are negative
            result <= {8'h00, quotient};
        end else if (sign && dividend_reg[7] && !divisor_reg[7]) begin
            // Dividend is negative, divisor is positive
            if (quotient[7]) begin
                result <= {remainder, ~(~quotient + 8'd1) + 8'd1};
            end else begin
                result <= {remainder, ~quotient + 8'd1};
            end
        end else if (sign && !dividend_reg[7] && divisor_reg[7]) begin
            // Dividend is positive, divisor is negative
            if (quotient[7]) begin
                result <= {remainder, ~(~quotient + 8'd1) + 8'd1};
            end else begin
                result <= {remainder, ~quotient + 8'd1};
            end
        end else begin
            // Both dividend and divisor are positive
            result <= {remainder, quotient};
        end
    end
end

// Step 7: Reset Logic
// Reset logic is already handled in the first always block

endmodule