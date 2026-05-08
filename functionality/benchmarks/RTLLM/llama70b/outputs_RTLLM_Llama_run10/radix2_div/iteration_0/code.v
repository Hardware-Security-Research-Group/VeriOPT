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

// Step 2: Declare internal registers and wires
reg [8:0] abs_dividend; // 9-bit register to store the absolute value of the dividend shifted left by one bit
reg [7:0] abs_divisor; // 8-bit register to store the absolute value of the divisor
reg [7:0] neg_divisor; // 8-bit register to store the negated absolute value of the divisor
reg [16:0] SR; // 17-bit register to store the shift register
reg [3:0] cnt; // 4-bit register to store the counter
reg start_cnt; // 1-bit register to indicate the start of the division process
reg carry_out; // 1-bit wire to store the carry-out of the subtraction

// Step 3: Initialize the module
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        // Initialize the module
        abs_dividend <= 0;
        abs_divisor <= 0;
        neg_divisor <= 0;
        SR <= 0;
        cnt <= 0;
        start_cnt <= 0;
        res_valid <= 0;
    end else if (opn_valid && !res_valid) begin
        // Step 3: Save the inputs and initialize the shift register
        if (sign) begin
            abs_dividend <= {1'b0, (dividend[7] ? ~dividend + 1 : dividend)};
            abs_divisor <= (divisor[7] ? ~divisor + 1 : divisor);
        end else begin
            abs_dividend <= {1'b0, dividend};
            abs_divisor <= divisor;
        end
        neg_divisor <= ~abs_divisor;
        SR <= {1'b0, abs_dividend};
        cnt <= 1;
        start_cnt <= 1;
    end else if (start_cnt) begin
        // Step 4: Perform the division process
        if (cnt == 8) begin
            // Division is complete
            cnt <= 0;
            start_cnt <= 0;
            SR <= {SR[15:8], SR[7:0] - neg_divisor};
        end else begin
            // Update the shift register
            if (SR[0] >= neg_divisor[0]) begin
                SR <= {SR[16:1], 1'b1};
                carry_out <= 1'b1;
            end else begin
                SR <= {SR[16:1], 1'b0};
                carry_out <= 1'b0;
            end
            SR <= {SR[15:0], carry_out};
            cnt <= cnt + 1;
        end
    end
end

// Step 5: Manage the result validity
always @(posedge clk) begin
    if (rst) begin
        res_valid <= 0;
    end else if (start_cnt && cnt == 8) begin
        res_valid <= 1;
    end else if (res_valid) begin
        res_valid <= 0;
    end
end

// Step 6: Update the output
always @(posedge clk) begin
    if (res_valid) begin
        result <= {SR[15:8], SR[7:0]};
    end
end

endmodule