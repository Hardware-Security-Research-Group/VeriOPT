module radix2_div (
    input wire clk,
    input wire rst,
    input wire sign,
    input wire [7:0] dividend,
    input wire [7:0] divisor,
    input wire opn_valid,
    input wire res_ready, 
    output reg res_valid,
    output reg [15:0] result
);

    // Parameters
    parameter WIDTH = 8;
    parameter CNT_WIDTH = 4; // Enough to count to 8

    // Registers and wires
    reg [2*WIDTH:0] SR; // Shift register to store intermediate results
    reg [WIDTH:0] NEG_DIVISOR; // Negated absolute value of divisor
    reg [WIDTH:0] DIVISOR_ABS; // Absolute value of divisor for calculation
    reg [WIDTH:0] DIVIDEND_ABS; // Absolute value of dividend for calculation
    reg [CNT_WIDTH-1:0] cnt; // Counter to track number of shifts
    reg start_cnt; // Flag to indicate start of division process
    reg dividend_neg, divisor_neg; // Flags for sign handling

    // Reset logic
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Initialize all registers and flags
            SR <= 0;
            NEG_DIVISOR <= 0;
            DIVISOR_ABS <= 0;
            DIVIDEND_ABS <= 0;
            cnt <= 0;
            start_cnt <= 0;
            res_valid <= 0;
            dividend_neg <= 0;
            divisor_neg <= 0;
        end else begin
            // Operation Start
            if (opn_valid && !res_valid) begin
                // Fix: Handle signed division
                if (sign) begin
                    dividend_neg <= dividend[7];
                    divisor_neg <= divisor[7];
                    DIVIDEND_ABS <= dividend[7] ? (~dividend + 1'b1) : dividend;
                    DIVISOR_ABS <= divisor[7] ? (~divisor + 1'b1) : divisor;
                end else begin
                    DIVIDEND_ABS <= dividend;
                    DIVISOR_ABS <= divisor;
                end

                // Fix: Correct edge case handling
                if (DIVISOR_ABS == 0) begin
                    result <= 16'hFFFF; // Indicate error (all bits set)
                    res_valid <= 1;
                end else begin
                    // Initialize division process
                    SR <= {DIVIDEND_ABS, 1'b0};
                    NEG_DIVISOR <= {~DIVISOR_ABS + 1'b1, 1'b0}; 
                    cnt <= 1;
                    start_cnt <= 1;
                end
            end

            // Division Process
            if (start_cnt) begin
                if (cnt == WIDTH) begin
                    // Finalize division and set res_valid
                    start_cnt <= 0;
                    res_valid <= 1;
                    result[15:8] <= SR[2*WIDTH-1:WIDTH]; // Remainder
                    result[7:0] <= SR[WIDTH-1:0]; // Quotient
                    // Fix: Correct sign adjustment
                    if (sign && (dividend_neg ^ divisor_neg)) begin
                        result[7:0] <= ~SR[WIDTH-1:0] + 1'b1; // Adjust quotient sign
                    end
                end else begin
                    // Perform division step
                    cnt <= cnt + 1;
                    // Fix: Ensure subtraction logic is correct
                    if (SR[2*WIDTH-1:WIDTH] >= DIVISOR_ABS) begin
                        SR <= {SR[2*WIDTH-2:0], 1'b1}; // Shift left with carry-out
                        SR[2*WIDTH-1:WIDTH] <= SR[2*WIDTH-1:WIDTH] - DIVISOR_ABS; // Subtract
                    end else begin
                        SR <= {SR[2*WIDTH-2:0], 1'b0}; // Shift left without carry-out
                    end
                end
            end

            // Reset res_valid on result consumption
            if (res_ready && res_valid) begin
                res_valid <= 0;
            end
        end
    end

endmodule