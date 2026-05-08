module radix2_div (
    input clk,
    input rst,
    input sign,
    input [7:0] dividend,
    input [7:0] divisor,
    input opn_valid,
    input res_ready,  // New input port for result readiness
    output reg res_valid,
    output reg [15:0] result
);

    // Parameters
    parameter WIDTH = 8;

    // Registers and Wires
    reg [15:0] SR;  // Shift register for intermediate storage
    reg [7:0] abs_dividend, abs_divisor;  // Absolute values of dividend and divisor
    reg [8:0] NEG_DIVISOR;  // Negated absolute value of divisor
    reg [3:0] cnt;  // Counter for division iterations
    reg start_cnt;  // Indicates the start of the division process
    reg res_valid_reg;  // Internal register for result validity

    // Reset Logic and Operation Start
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            cnt <= 0;
            start_cnt <= 0;
            res_valid_reg <= 0;
            SR <= 0;  // Initialize SR to zero on reset
            result <= 0;  // Initialize result to zero on reset
        end else if (opn_valid && !res_valid_reg) begin
            // Check for division by zero
            if (divisor == 0) begin
                res_valid_reg <= 1;
                result <= 16'hXXXX;  // Indicate error
                $display("Error: Division by zero");  // Debug: Indicate division by zero
            end else begin
                // Capture inputs and initialize
                abs_dividend <= sign ? (dividend[7] ? -dividend : dividend) : dividend;
                abs_divisor <= sign ? (divisor[7] ? -divisor : divisor) : divisor;
                SR <= {8'b0, abs_dividend} << 1;  // Initialize SR with shifted dividend
                NEG_DIVISOR <= -abs_divisor;  // Calculate negated divisor
                cnt <= 1;
                start_cnt <= 1;
                $display("Start Division: abs_dividend = %d, abs_divisor = %d", abs_dividend, abs_divisor);  // Debug: Start conditions
            end
        end
    end

    // Division Process
    always @(posedge clk) begin
        if (start_cnt) begin
            if (cnt == 8) begin
                // Division complete
                cnt <= 0;
                start_cnt <= 0;
                res_valid_reg <= 1;
                if (sign && (dividend[7] ^ divisor[7])) begin
                    result <= {SR[15:8], -SR[7:0]};  // Adjust for signed division
                end else begin
                    result <= {SR[15:8], SR[7:0]};  // Normal unsigned result
                end
                $display("Division complete: result = %h", result);  // Debug: Print result
            end else begin
                // Increment counter and update SR
                cnt <= cnt + 1;
                {SR[15:0], SR[15]} <= {SR[14:0], 1'b0} - {NEG_DIVISOR, 1'b1};
                if (SR[15]) begin
                    SR[7:0] <= SR[7:0] + abs_divisor;  // Restore if subtraction is negative
                end
                $display("Cycle %d: SR = %h, cnt = %d, NEG_DIVISOR = %h", cnt, SR, cnt, NEG_DIVISOR);  // Debug: Print state
            end
        end
    end

    // Result Validity Management
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            res_valid <= 0;
        end else if (res_ready) begin
            res_valid <= 0;  // Clear res_valid when the result is consumed
        end else begin
            res_valid <= res_valid_reg;
        end
    end

endmodule