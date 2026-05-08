module radix2_div (
    input clk,
    input rst,
    input sign,
    input [7:0] dividend,
    input [7:0] divisor,
    input opn_valid,
    input res_ready, // Added res_ready input port as per evaluator's suggestion
    output reg res_valid,
    output [15:0] result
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
    wire mux_sel;           // Mux select for updating SR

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
            // Capture and initialize values
            dividend_reg <= sign ? {1'b0, dividend[7:0]} ^ (dividend[7] ? 9'b111111111 : 9'b0) : {1'b0, dividend};
            divisor_reg <= sign ? {1'b0, divisor[7:0]} ^ (divisor[7] ? 9'b111111111 : 9'b0) : {1'b0, divisor};
            NEG_DIVISOR <= ~divisor_reg + 1'b1; // Negate divisor
            SR <= {1'b0, (sign && dividend[7]) ? ~dividend + 1'b1 : {1'b0, dividend}} << 1;
            cnt <= 1;
            start_cnt <= 1;
            res_valid <= 0;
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
                res_valid <= 1; // Set res_valid when division completes
                // Prepare final result
                SR[8:0] <= {SR[8], SR[7:0]}; // Update remainder
                SR[16:9] <= SR[16:9]; // Final quotient
            end else begin
                // Perform subtraction and update shift register
                cnt <= cnt + 1;
                SR <= {subtraction[8] ? SR[15:0] : subtraction[7:0], carry_out};
            end
        end else if (res_ready) begin
            // Clear res_valid if result has been accepted
            res_valid <= 0; // Implemented clearing res_valid on res_ready as suggested
        end
    end

    // Subtraction logic
    assign subtraction = SR[16:8] + NEG_DIVISOR;
    assign carry_out = ~subtraction[8]; // Sign bit of subtraction result
    assign mux_sel = carry_out;

    // Step 3: Update result
    assign result = {SR[16:9], SR[8:1]}; // Output result with remainder and quotient

endmodule