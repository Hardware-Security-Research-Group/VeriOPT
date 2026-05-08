module floating_point_adder #(
    parameter WIDTH = 32,      // Total width of the floating point number
    parameter EXP_WIDTH = 8,   // Width of the exponent
    parameter MANT_WIDTH = 23  // Width of the mantissa/significand
)(
    input clk,
    input rst,
    input [WIDTH-1:0] a,
    input [WIDTH-1:0] b,
    input [2:0] rnd_mode,  // Rounding mode control
    output reg [WIDTH-1:0] sum,
    output reg [2:0] exception_flags
);

    // Internal registers for computation
    reg [EXP_WIDTH-1:0] exp_a, exp_b;
    reg [MANT_WIDTH:0] mant_a, mant_b;
    reg sign_a, sign_b;
    reg [EXP_WIDTH-1:0] exp_diff;
    reg [MANT_WIDTH:0] aligned_mant_a, aligned_mant_b;
    reg [MANT_WIDTH+1:0] mant_sum;
    reg result_sign;
    reg [EXP_WIDTH-1:0] result_exp;
    reg [MANT_WIDTH:0] normalized_mant;
    reg rounding_bit;

    // State machine states
    typedef enum reg [2:0] {
        IDLE = 3'b000,
        DECOMPOSE = 3'b001,
        ALIGN = 3'b010,
        ADD = 3'b011,
        NORMALIZE = 3'b100,
        ROUND = 3'b101,
        EXCEPTION = 3'b110,
        DONE = 3'b111
    } state_t;
    
    // Current and next state signals
    reg [2:0] current_state, next_state;

    // Sequential logic for state transitions
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            current_state <= IDLE;
        end else begin
            current_state <= next_state;
        end
    end

    // Next state logic
    always @(*) begin
        case (current_state)
            IDLE: next_state = DECOMPOSE;
            DECOMPOSE: next_state = ALIGN;
            ALIGN: next_state = ADD;
            ADD: next_state = NORMALIZE;
            NORMALIZE: next_state = ROUND;
            ROUND: next_state = EXCEPTION;
            EXCEPTION: next_state = DONE;
            DONE: next_state = IDLE;
            default: next_state = IDLE;
        endcase
    end

    // Combinational logic based on state
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Reset all outputs and internal registers
            sum <= 0;
            exception_flags <= 3'b000;
            exp_a <= 0;
            exp_b <= 0;
            mant_a <= 0;
            mant_b <= 0;
            sign_a <= 0;
            sign_b <= 0;
            exp_diff <= 0;
            aligned_mant_a <= 0;
            aligned_mant_b <= 0;
            mant_sum <= 0;
            result_sign <= 0;
            result_exp <= 0;
            normalized_mant <= 0;
            rounding_bit <= 0;
        end else begin
            case (current_state)
                DECOMPOSE: begin
                    // Handle special cases (zero, NaN, infinity)
                    if ((a[WIDTH-2:0] == 0) && (b[WIDTH-2:0] == 0)) begin
                        // Both operands are zero
                        sum <= {1'b0, {EXP_WIDTH{1'b0}}, {MANT_WIDTH{1'b0}}};
                        exception_flags <= 3'b000;
                    end else if (exp_a == {EXP_WIDTH{1'b1}} || exp_b == {EXP_WIDTH{1'b1}}) begin
                        // Check for NaN and infinity
                        if ((a[WIDTH-2:0] != 0) || (b[WIDTH-2:0] != 0)) begin
                            sum <= {1'b0, {EXP_WIDTH{1'b1}}, 1'b1, {MANT_WIDTH-1{1'b0}}}; // NaN
                            exception_flags <= 3'b100;
                        end else begin
                            sum <= {sign_a, {EXP_WIDTH{1'b1}}, {MANT_WIDTH{1'b0}}}; // Infinity
                            exception_flags <= 3'b000;
                        end
                    end else begin
                        // Normal operand decomposition
                        sign_a <= a[WIDTH-1];
                        sign_b <= b[WIDTH-1];
                        exp_a <= a[WIDTH-2:MANT_WIDTH];
                        exp_b <= b[WIDTH-2:MANT_WIDTH];
                        mant_a <= {1'b1, a[MANT_WIDTH-1:0]}; // Adding the hidden '1'
                        mant_b <= {1'b1, b[MANT_WIDTH-1:0]}; // Adding the hidden '1'
                    end
                end
                ALIGN: begin
                    // Exponent alignment
                    if (exp_a > exp_b) begin
                        exp_diff <= exp_a - exp_b;
                        aligned_mant_a <= mant_a;
                        aligned_mant_b <= mant_b >> exp_diff;
                        result_exp <= exp_a;
                    end else begin
                        exp_diff <= exp_b - exp_a;
                        aligned_mant_a <= mant_a >> exp_diff;
                        aligned_mant_b <= mant_b;
                        result_exp <= exp_b;
                    end
                end
                ADD: begin
                    // Significand addition
                    if (sign_a == sign_b) begin
                        mant_sum <= aligned_mant_a + aligned_mant_b;
                        result_sign <= sign_a;
                    end else if (aligned_mant_a > aligned_mant_b) begin
                        mant_sum <= aligned_mant_a - aligned_mant_b;
                        result_sign <= sign_a;
                    end else begin
                        mant_sum <= aligned_mant_b - aligned_mant_a;
                        result_sign <= sign_b;
                    end
                end
                NORMALIZE: begin
                    // Normalization
                    if (mant_sum[MANT_WIDTH+1]) begin
                        normalized_mant <= mant_sum[MANT_WIDTH+1:1];
                        result_exp <= result_exp + 1;
                    end else if (mant_sum[MANT_WIDTH]) begin
                        normalized_mant <= mant_sum[MANT_WIDTH:0];
                    end else begin
                        normalized_mant <= mant_sum[MANT_WIDTH-1:0] << 1;
                        result_exp <= result_exp - 1;
                    end
                end
                ROUND: begin
                    // Rounding based on mode
                    rounding_bit <= normalized_mant[0];
                    case (rnd_mode)
                        3'b000: begin // Round to Nearest, Ties to Even
                            if (rounding_bit) begin
                                normalized_mant <= normalized_mant + 1;
                                if (normalized_mant[MANT_WIDTH]) begin
                                    result_exp <= result_exp + 1;
                                end
                            end
                        end
                        3'b001: begin // Round towards Zero
                            // No change needed, truncate
                        end
                        3'b010: begin // Round towards Positive Infinity
                            if (result_sign == 0 && rounding_bit) begin
                                normalized_mant <= normalized_mant + 1;
                                if (normalized_mant[MANT_WIDTH]) begin
                                    result_exp <= result_exp + 1;
                                end
                            end
                        end
                        3'b011: begin // Round towards Negative Infinity
                            if (result_sign == 1 && rounding_bit) begin
                                normalized_mant <= normalized_mant + 1;
                                if (normalized_mant[MANT_WIDTH]) begin
                                    result_exp <= result_exp + 1;
                                end
                            end
                        end
                        default: begin
                            if (rounding_bit) begin
                                normalized_mant <= normalized_mant + 1;
                                if (normalized_mant[MANT_WIDTH]) begin
                                    result_exp <= result_exp + 1;
                                end
                            end
                        end
                    endcase
                end
                EXCEPTION: begin
                    // Exception handling
                    exception_flags <= 3'b000;
                    if (result_exp >= (1 << EXP_WIDTH) - 1) begin
                        exception_flags[0] <= 1; // Overflow
                        sum <= {result_sign, {EXP_WIDTH{1'b1}}, {MANT_WIDTH{1'b0}}}; // Set to infinity
                    end else if (result_exp == 0 && normalized_mant == 0) begin
                        exception_flags[1] <= 1; // Underflow
                    end else if ((a[WIDTH-2:0] == 0 && b[WIDTH-2:0] == 0) || 
                                 (exp_a == {EXP_WIDTH{1'b1}} && exp_b == {EXP_WIDTH{1'b1}})) begin
                        exception_flags[2] <= 1; // Invalid operation (NaN)
                        sum <= {1'b0, {EXP_WIDTH{1'b1}}, 1'b1, {MANT_WIDTH-1{1'b0}}}; // Set to NaN
                    end else begin
                        // Final result construction
                        sum <= {result_sign, result_exp, normalized_mant[MANT_WIDTH-1:0]};
                    end
                end
                DONE: begin
                    // Hold final result
                end
            endcase
        end
    end

endmodule