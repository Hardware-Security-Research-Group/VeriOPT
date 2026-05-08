module radix2_div (
    input clk,
    input rst,
    input sign,
    input [7:0] dividend,
    input [7:0] divisor,
    input opn_valid,
    input res_ready,
    output reg res_valid,
    output reg [15:0] result
);

    // Internal registers and wires
    reg [8:0] dividend_reg; // 9-bit to handle signed operations
    reg [8:0] divisor_reg;  // 9-bit to handle signed operations
    reg [8:0] NEG_DIVISOR;  // Negated divisor
    reg [16:0] SR;          // 17-bit shift register for remainder and quotient
    reg [3:0] cnt;          // 4-bit counter for division iterations
    reg start_cnt;          // Start the division process
    wire [8:0] subtraction; // Result of subtraction
    wire carry_out;         // Carry out from subtraction

    // Correct handling of signed values
    wire [8:0] abs_dividend = sign && dividend[7] ? ~{1'b0, dividend} + 1'b1 : {1'b0, dividend};
    wire [8:0] abs_divisor = sign && divisor[7] ? ~{1'b0, divisor} + 1'b1 : {1'b0, divisor};
    wire dividend_sign = sign && dividend[7];
    wire divisor_sign = sign && divisor[7];

    // Step 1: Capture inputs and initialize registers
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            dividend_reg <= 0;
            divisor_reg <= 0;
            NEG_DIVISOR <= 0;
            SR <= 0;
            cnt <= 0;
            start_cnt <= 0;
            res_valid <= 0;
        end else if (opn_valid && !res_valid) begin
            // Initialize values
            if (divisor == 0) begin
                // Handle division by zero
                result <= 16'b0; // or another predefined value or error signal
                res_valid <= 1;
            end else begin
                dividend_reg <= abs_dividend;
                divisor_reg <= abs_divisor;
                NEG_DIVISOR <= ~abs_divisor + 1'b1; // Negate divisor
                SR <= {1'b0, abs_dividend} << 1;
                cnt <= 1;
                start_cnt <= 1;
                res_valid <= 0;
            end
        end
    end

    // Step 2: Division process
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            cnt <= 0;
            start_cnt <= 0;
        end else if (start_cnt) begin
            if (cnt == 4'b1000) begin
                // Completion of division
                cnt <= 0;
                start_cnt <= 0;
                res_valid <= 1;
                // Prepare final result with correct sign handling
                result[15:8] <= dividend_sign ? ~SR[16:9] + 1'b1 : SR[16:9]; // Remainder
                result[7:0] <= (dividend_sign ^ divisor_sign) ? ~SR[8:1] + 1'b1 : SR[8:1]; // Quotient
            end else begin
                // Perform subtraction and update shift register
                cnt <= cnt + 1;
                if (!subtraction[8]) begin
                    SR <= {subtraction[7:0], SR[7:0], 1'b1}; // Corrected shift and set quotient bit
                end else begin
                    SR <= {SR[15:0], 1'b0}; // Corrected shift without setting quotient bit
                end
            end
        end else if (res_ready) begin
            // Clear res_valid if result has been accepted
            res_valid <= 0;
        end
    end

    // Subtraction logic
    assign subtraction = SR[16:8] + NEG_DIVISOR;
    assign carry_out = ~subtraction[8]; // Sign bit of subtraction result

endmodule