// Step 1: Module Declaration
module radix2_div (
    input clk,
    input rst,
    input [7:0] dividend,
    input [7:0] divisor,
    input sign,
    input opn_valid,
    output res_valid,
    input res_ready,
    output [15:0] result
);

// Step 2: Internal Signal Declaration
reg [15:0] SR; // Shift register to store the dividend and quotient
reg [7:0] NEG_DIVISOR; // Negated absolute value of the divisor
reg [3:0] cnt; // Counter to track the number of iterations
reg start_cnt; // Flag to indicate the start of the division process
reg res_valid_int; // Internal signal to indicate the result validity
reg [7:0] temp_dividend; // Temporary signal to store the dividend
reg [7:0] temp_divisor; // Temporary signal to store the divisor
reg [7:0] quotient; // Temporary signal to store the quotient
reg [7:0] remainder; // Temporary signal to store the remainder

// Step 3: Initialization
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        // Step 4: Reset all internal signals
        SR <= 0;
        NEG_DIVISOR <= 0;
        cnt <= 0;
        start_cnt <= 0;
        res_valid_int <= 0;
        temp_dividend <= 0;
        temp_divisor <= 0;
        quotient <= 0;
        remainder <= 0;
    end else if (opn_valid && !res_valid_int) begin
        // Step 5: Initialize SR and NEG_DIVISOR
        if (divisor == 0) begin
            // Handle division by zero
            SR <= 0;
            NEG_DIVISOR <= 0;
            cnt <= 0;
            start_cnt <= 0;
            res_valid_int <= 1;
            // Fix: Add a comment to indicate that division by zero is handled
            // $display("Warning: Division by zero detected. Result is undefined.");
        end else if (dividend == 0) begin
            // Handle dividend is zero
            SR <= 0;
            NEG_DIVISOR <= 0;
            cnt <= 0;
            start_cnt <= 0;
            res_valid_int <= 1;
            // Fix: Add a comment to indicate that dividend is zero is handled
            // $display("Dividend is zero. Result is zero.");
        end else begin
            // Initialize SR and NEG_DIVISOR
            if (sign) begin
                // Fix: Handle signed division
                temp_dividend <= (dividend[7] == 1'b1) ? ~dividend + 1 : dividend;
                temp_divisor <= (divisor[7] == 1'b1) ? ~divisor + 1 : divisor;
            end else begin
                temp_dividend <= dividend;
                temp_divisor <= divisor;
            end
            SR <= {1'b0, temp_dividend};
            NEG_DIVISOR <= ~temp_divisor;
            cnt <= 1;
            start_cnt <= 1;
        end
    end else if (start_cnt) begin
        // Step 6: Division process
        if (cnt == 8) begin
            // Step 7: Division complete
            cnt <= 0;
            start_cnt <= 0;
            remainder <= SR[7:0];
            quotient <= SR[15:8];
            res_valid_int <= 1;
        end else begin
            // Step 8: Update SR and cnt
            reg [8:0] temp;
            temp = SR[15:8] - NEG_DIVISOR;
            SR <= {temp[8], SR[15:1]};
            cnt <= cnt + 1;
        end
    end
end

// Step 9: Result Validity
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        res_valid_int <= 0;
    end else if (start_cnt && cnt == 8) begin
        res_valid_int <= 1;
    end else if (res_valid_int && res_ready) begin
        res_valid_int <= 0;
        // Fix: Reset res_valid_int to 0 when res_ready is high
    end
end

// Step 10: Output Assignment
assign res_valid = res_valid_int;
if (sign) begin
    // Fix: Handle signed division
    assign result = {(dividend[7] == 1'b1 && divisor[7] == 1'b1) ? 8'd0 : (dividend[7] == 1'b1) ? ~(SR[7:0]) + 1 : SR[7:0], (dividend[7] == 1'b1 && divisor[7] == 1'b1) ? SR[15:8] : (dividend[7] == 1'b1) ? ~(SR[15:8]) + 1 : SR[15:8]};
end else begin
    assign result = {SR[7:0], SR[15:8]};
end

endmodule