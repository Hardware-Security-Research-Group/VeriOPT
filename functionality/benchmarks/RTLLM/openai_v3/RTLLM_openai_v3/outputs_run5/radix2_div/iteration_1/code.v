module radix2_div (
    input wire clk,
    input wire rst,
    input wire sign,
    input wire [7:0] dividend,
    input wire [7:0] divisor,
    input wire opn_valid,
    input wire res_ready, // Fix: Add the res_ready port
    output reg res_valid,
    output reg [15:0] result
);

    // Parameters
    parameter WIDTH = 8;
    parameter CNT_WIDTH = 4; // Enough to count to 8

    // Registers and wires
    reg [2*WIDTH:0] SR; // Shift register to store intermediate results
    reg [WIDTH:0] NEG_DIVISOR; // Negated absolute value of divisor
    reg [CNT_WIDTH-1:0] cnt; // Counter to track number of shifts
    reg start_cnt; // Flag to indicate start of division process

    // Reset logic
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Initialize all registers and flags
            SR <= 0;
            NEG_DIVISOR <= 0;
            cnt <= 0;
            start_cnt <= 0;
            res_valid <= 0;
        end else begin
            // Operation Start
            if (opn_valid && !res_valid) begin
                // Store inputs and initialize division process
                SR <= {dividend, 1'b0}; // Shift left dividend by 1
                NEG_DIVISOR <= {~divisor + 1'b1, 1'b0}; // Negate divisor
                cnt <= 1;
                start_cnt <= 1;
            end

            // Division Process
            if (start_cnt) begin
                // Check if division process is complete
                if (cnt == WIDTH) begin
                    // Finalize division and set res_valid
                    start_cnt <= 0;
                    res_valid <= 1;
                    result <= SR[2*WIDTH-1:0]; // Extract quotient and remainder
                end else begin
                    // Perform division step
                    cnt <= cnt + 1;

                    // Perform subtraction
                    if (SR[2*WIDTH-1:WIDTH] >= NEG_DIVISOR) begin
                        SR <= {SR[2*WIDTH-2:0], 1'b1}; // Shift left with carry-out
                    end else begin
                        SR <= {SR[2*WIDTH-2:0], 1'b0}; // Shift left without carry-out
                    end
                end
            end

            // Fix: Reset res_valid on result consumption
            if (res_ready && res_valid) begin
                res_valid <= 0;
            end
        end
    end

endmodule