// Step 1: Declare the module and its ports
module radix2_div(
    input clk,
    input rst,
    input sign,
    input [7:0] dividend,
    input [7:0] divisor,
    input opn_valid,
    output reg res_valid,
    output reg [15:0] result
);

// Step 2: Initialize the internal signals and registers
reg [15:0] SR; // Shift register to store the dividend and quotient
reg [7:0] NEG_DIVISOR; // Negated absolute value of the divisor
reg [7:0] cnt; // Counter to keep track of the division process
reg start_cnt; // Signal to indicate the start of the division process

// Step 3: Operation Start
always @(posedge clk or negedge rst) begin
    // Reset the internal signals and registers
    if (!rst) begin
        SR <= 0;
        NEG_DIVISOR <= 0;
        cnt <= 0;
        start_cnt <= 0;
        res_valid <= 0;
    end else if (opn_valid && !res_valid) begin
        // Save the inputs and initialize the shift register
        // Fix: Take the two's complement of dividend if it is negative
        if (sign && dividend[7]) begin
            SR <= {8'd0, ~dividend + 1}; // Take the two's complement of dividend
        end else begin
            SR <= {8'd0, dividend};
        end
        // Fix: Take the two's complement of divisor if it is negative
        if (sign && divisor[7]) begin
            NEG_DIVISOR <= ~divisor + 1; // Take the two's complement of divisor
        end else begin
            NEG_DIVISOR <= divisor;
        end
        cnt <= 8;
        start_cnt <= 1;
        res_valid <= 0;
    end else if (start_cnt) begin
        // Perform the division process
        if (cnt == 0) begin
            start_cnt <= 0;
            res_valid <= 1;
        end else begin
            cnt <= cnt - 1;
            if (SR[15:8] >= NEG_DIVISOR) begin
                // Fix: Subtract NEG_DIVISOR from SR[15:8] and update SR with the result
                SR <= (SR[15:8] - NEG_DIVISOR) << 8 | SR[7:0] | 1'b1;
            end else begin
                // Fix: Shift the shift register right and insert 0
                SR <= SR >> 1;
            end
        end
    end else if (!opn_valid && res_valid) begin
        res_valid <= 0;
    end
end

// Step 4: Update the result
always @(posedge clk) begin
    // Update the result when res_valid is high
    if (rst) begin
        result <= 0;
    end else if (res_valid) begin
        // Fix: Update the result with the quotient and remainder
        result <= SR;
    end
end

endmodule