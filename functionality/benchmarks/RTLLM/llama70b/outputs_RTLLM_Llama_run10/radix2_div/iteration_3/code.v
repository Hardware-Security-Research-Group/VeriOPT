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
// abs_dividend: 9-bit register to store the absolute value of the dividend shifted left by one bit
reg [8:0] abs_dividend;
// abs_divisor: 8-bit register to store the absolute value of the divisor
reg [7:0] abs_divisor;
// neg_divisor: 8-bit register to store the negated absolute value of the divisor
reg [7:0] neg_divisor;
// SR: 17-bit register to store the shift register
reg [16:0] SR;
// cnt: 4-bit register to store the counter
reg [3:0] cnt;
// start_cnt: 1-bit register to indicate the start of the division process
reg start_cnt;
// carry_out: 1-bit wire to store the carry-out of the subtraction
reg carry_out;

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
        // Check if opn_valid is high and res_valid is low
        if (divisor == 0) begin
            // Handle division by zero error
            $display("Error: Division by zero");
        end else begin
            // Save the inputs and initialize the shift register
            // Fix: Use the correct width for the expression
            if (sign) begin
                // Handle signed division
                abs_dividend <= {1'b0, (dividend[7] ? (~dividend + 8'd1) : dividend)}; // Fix: Corrected the expression
                abs_divisor <= (divisor[7] ? (~divisor + 8'd1) : divisor); // Fix: Corrected the expression
            end else begin
                // Handle unsigned division
                abs_dividend <= {1'b0, dividend};
                abs_divisor <= divisor;
            end
            neg_divisor <= ~abs_divisor;
            SR <= {1'b0, abs_dividend};
            cnt <= 1;
            start_cnt <= 1;
        end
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
                // Calculate carry-out
                SR <= {SR[16:1], 1'b1};
                carry_out <= 1'b1;
            end else begin
                SR <= {SR[16:1], 1'b0};
                carry_out <= 1'b0;
            end
            SR <= {SR[15:1], carry_out}; // Fix: Corrected the bit width
            cnt <= cnt + 1;
        end
    end
end

// Step 5: Manage the result validity
always @(posedge clk) begin
    if (rst) begin
        // Reset res_valid
        res_valid <= 0;
    end else if (start_cnt && cnt == 8) begin
        // Set res_valid when division is complete
        res_valid <= 1;
    end else if (res_valid) begin
        // Clear res_valid when result is consumed
        res_valid <= 0;
    end
end

// Step 6: Update the output
always @(posedge clk) begin
    if (res_valid) begin
        // Update output when result is valid
        result <= {SR[15:8], SR[7:0]};
    end
end

endmodule