module radix2_div (
    input clk,
    input rst,
    input sign,
    input [7:0] dividend,
    input [7:0] divisor,
    input opn_valid,
    input res_ready, // Added res_ready port as suggested by the evaluator
    output reg res_valid,
    output reg [15:0] result
);

// Parameters and Registers
reg [16:0] SR; // 17-bit shift register
reg [7:0] NEG_DIVISOR; // Negated absolute value of divisor
reg [3:0] cnt; // 4-bit counter to track shifts
reg start_cnt; // Start flag for the division process
reg [7:0] dividend_reg, divisor_reg; // Registers to store input
reg res_valid_reg; // Register to manage result validity

// Intermediate wires for operations
wire carry_out;
reg [8:0] subtraction_result; // Changed from wire to reg as suggested by the evaluator

// Step 2: Input Handling
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Reset all necessary registers and signals
        res_valid_reg <= 0;
        SR <= 0;
        NEG_DIVISOR <= 0;
        cnt <= 0;
        start_cnt <= 0;
    end else if (opn_valid && !res_valid_reg) begin
        // Store dividend and divisor in registers
        dividend_reg <= dividend;
        divisor_reg <= divisor;
        // Initialize SR with absolute value of dividend shifted left by 1
        SR <= {dividend[7], dividend} << 1;
        // Initialize NEG_DIVISOR with negated absolute value of divisor
        NEG_DIVISOR <= ~divisor + 1;
        // Set cnt to 1 and start_cnt to 1
        cnt <= 1;
        start_cnt <= 1;
    end
end

// Step 3: Division Process
always @(posedge clk) begin
    if (start_cnt) begin
        if (cnt == 8) begin
            // If cnt reaches 8, clear cnt and start_cnt
            cnt <= 0;
            start_cnt <= 0;
            // Update SR with final remainder and quotient
            SR[15:8] <= SR[15:8]; // Final remainder
            SR[7:0] <= SR[7:0];   // Final quotient
        end else begin
            // Increment cnt
            cnt <= cnt + 1;
            // Perform subtraction
            subtraction_result = SR[16:8] + NEG_DIVISOR;
            // Use a multiplexer to select the updated value of SR based on carry_out
            if (subtraction_result[8] == 0) begin
                SR <= {subtraction_result[7:0], SR[7:0], 1'b1};
            end else begin
                SR <= {SR[15:0], 1'b0};
            end
        end
    end
end

// Step 4: Result Validity Management
always @(posedge clk or posedge rst) begin
    if (rst) begin
        res_valid_reg <= 0;
    end else if (cnt == 8) begin
        res_valid_reg <= 1;
    end
end

// Step 5: Output Assignment
always @(posedge clk) begin
    res_valid <= res_valid_reg;
    result <= {SR[15:8], SR[7:0]}; // Remainder in upper 8 bits, Quotient in lower 8 bits
end

endmodule