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

    // Parameters
    localparam WIDTH = 8;
    localparam RESULT_WIDTH = 16;

    // Registers and Wires
    reg [WIDTH-1:0] dividend_reg, divisor_reg;
    reg [RESULT_WIDTH-1:0] SR;
    reg [WIDTH-1:0] NEG_DIVISOR;
    reg [3:0] cnt;
    reg start_cnt;
    reg res_valid_reg;
    
    // Fix: Change subtraction_result from wire to reg
    reg [WIDTH:0] subtraction_result;
    
    // Fix: Change carry_out from wire to reg
    reg carry_out;

    // Initial Setup and Reset Logic
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            SR <= 0;
            cnt <= 0;
            start_cnt <= 0;
            res_valid_reg <= 0;
        end else begin
            // Operation Start Logic
            if (opn_valid && !res_valid_reg) begin
                dividend_reg <= dividend;
                divisor_reg <= divisor;
                SR <= {1'b0, dividend} << 1;
                NEG_DIVISOR <= ~divisor + 1; // Two's complement for negation
                cnt <= 1;
                start_cnt <= 1;
            end

            // Division Process
            if (start_cnt) begin
                if (cnt == 8) begin
                    cnt <= 0;
                    start_cnt <= 0;
                    res_valid_reg <= 1;
                end else begin
                    cnt <= cnt + 1;
                    // Perform subtraction
                    subtraction_result = {SR[15:8]} + NEG_DIVISOR;
                    carry_out = !subtraction_result[WIDTH];
                    // Update SR based on carry_out
                    SR <= {subtraction_result[WIDTH-1:0], SR[7:0], carry_out};
                end
            end
        end
    end

    // Result Validity Logic
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            res_valid <= 0;
        end else begin
            res_valid <= res_valid_reg;
            if (res_valid_reg) begin
                result <= SR;
            end
        end
    end

endmodule