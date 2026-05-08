module radix2_div (
    input wire clk,             // Clock signal for synchronous operation
    input wire rst,             // Reset signal
    input wire sign,            // Sign indicator for signed (1) / unsigned (0) operation
    input wire [7:0] dividend,  // 8-bit dividend input
    input wire [7:0] divisor,   // 8-bit divisor input
    input wire opn_valid,       // Operation valid signal
    input wire res_ready,       // Result ready signal for consumption
    output reg res_valid,       // Result valid signal
    output reg [15:0] result    // 16-bit result (remainder: upper 8 bits, quotient: lower 8 bits)
);

    // Internal Parameters
    parameter WIDTH = 8;
    parameter RESULT_WIDTH = 16;

    // Internal Registers and Wires
    reg [RESULT_WIDTH-1:0] SR;        // Shift register for intermediate results
    reg [WIDTH-1:0] NEG_DIVISOR;      // Negated divisor value
    reg [3:0] cnt;                    // Counter for division steps
    reg start_cnt;                    // Flag to start counting
    wire [WIDTH-1:0] dividend_abs;    // Absolute value of dividend
    wire [WIDTH-1:0] divisor_abs;     // Absolute value of divisor
    reg [WIDTH:0] subtraction_result; // Subtraction result with extra bit for carry
    reg [WIDTH-1:0] quotient;         // Changed from wire to reg for quotient
    reg [WIDTH-1:0] remainder;        // Changed from wire to reg for remainder

    // Calculate the absolute values for signed operation
    wire [WIDTH-1:0] dividend_signed = sign ? (dividend[WIDTH-1] ? ~dividend + 1 : dividend) : dividend;
    wire [WIDTH-1:0] divisor_signed = sign ? (divisor[WIDTH-1] ? ~divisor + 1 : divisor) : divisor;
    
    assign dividend_abs = dividend_signed;
    assign divisor_abs = divisor_signed;

    // Initial Setup - Initialize control and data registers
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            SR <= 0;
            NEG_DIVISOR <= 0;
            cnt <= 0;
            start_cnt <= 0;
            res_valid <= 0;
            quotient <= 0;
            remainder <= 0;
        end else if (opn_valid && !res_valid) begin
            SR <= {8'b0, dividend_abs};  // Load dividend into shift register
            NEG_DIVISOR <= ~divisor_abs + 1; // Precompute two's complement for NEG_DIVISOR
            cnt <= 0;
            start_cnt <= 1;
        end
    end

    // Division Process - Perform iterative division
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            cnt <= 0;
            start_cnt <= 0;
        end else if (start_cnt) begin
            if (cnt < 8) begin
                // Perform subtraction and determine quotient bit
                subtraction_result = {SR[RESULT_WIDTH-2:0], 1'b0} + {1'b0, NEG_DIVISOR};
                if (!subtraction_result[WIDTH]) begin
                    SR <= {subtraction_result[WIDTH-1:0], 1'b1}; // Successful subtraction
                end else begin
                    SR <= {SR[RESULT_WIDTH-2:0], 1'b0}; // Unsuccessful subtraction
                end
                cnt <= cnt + 1;
            end else begin
                // Division complete
                start_cnt <= 0;
                // Extract quotient and remainder from SR
                quotient <= SR[7:0];
                remainder <= SR[15:8];
                // Adjust sign for signed division
                if (sign && (dividend[7] ^ divisor[7])) begin
                    quotient <= ~quotient + 1; // Correct the sign of the quotient
                end
                if (sign && dividend[7]) begin
                    remainder <= ~remainder + 1; // Correct the sign of the remainder
                end
                result <= {remainder, quotient}; // Combine remainder and quotient for output
                res_valid <= 1;
            end
        end else if (res_valid && res_ready) begin
            // Result Management - Reset result valid flag after consumption
            res_valid <= 0;
        end
    end

endmodule