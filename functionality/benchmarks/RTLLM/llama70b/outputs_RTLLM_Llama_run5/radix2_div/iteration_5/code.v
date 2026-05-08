module radix2_div(
    input clk,
    input rst,
    input sign,
    input [7:0] dividend,
    input [7:0] divisor,
    input opn_valid,
    output res_valid,
    input res_ready,
    output reg [15:0] result
);

// Step 1: Declare the Module and Parameters
parameter DIV_WIDTH = 8;
parameter RESULT_WIDTH = 16;

// Step 2: Initialize Registers and Signals
reg [DIV_WIDTH-1:0] div_reg; // Register to store the dividend
reg [DIV_WIDTH-1:0] dvs_reg; // Register to store the divisor
reg [DIV_WIDTH-1:0] quotient; // Register to store the quotient
reg [DIV_WIDTH-1:0] remainder; // Register to store the remainder
reg [2:0] cnt; // Counter to track the division steps
reg start_cnt; // Flag to indicate the start of the division process
reg res_valid_reg; // Register to manage result validity

// Step 3: Operation Start Logic
always @(posedge clk or negedge rst) begin
    if (~rst) begin
        // Reset all registers and signals
        div_reg <= 0;
        dvs_reg <= 0;
        quotient <= 0;
        remainder <= 0;
        cnt <= 0;
        start_cnt <= 0;
        res_valid_reg <= 0;
    end else begin
        // Operation Start Logic
        if (opn_valid && !res_valid_reg) begin
            // Step 4: Save inputs and initialize registers
            // Fix: Check for division by zero
            if (divisor == 0) begin
                // Handle division by zero
                result <= 16'd0;
                res_valid_reg <= 1;
            end else begin
                div_reg <= dividend;
                dvs_reg <= divisor;
                quotient <= 0;
                remainder <= dividend; // Initialize remainder with dividend
                cnt <= 0;
                start_cnt <= 1;
                // Fix: Handle signed division
                if (sign) begin
                    if (dividend[7] == 1'b1) begin
                        remainder <= ~dividend + 1;
                    end
                    if (divisor[7] == 1'b1) begin
                        dvs_reg <= ~divisor + 1;
                    end
                end
            end
        end
        
        // Step 5: Division Process Logic
        if (start_cnt) begin
            // Step 6: Check if division is complete
            if (cnt == 8) begin // Division complete
                // Step 7: Update result and clear flags
                cnt <= 0;
                start_cnt <= 0;
                // Fix: Update result with remainder and quotient
                // Fix: Handle signed result
                if (sign) begin
                    if (dividend[7] == 1'b1) begin
                        result <= {remainder, -quotient};
                    end else if (divisor[7] == 1'b1) begin
                        result <= {remainder, -quotient};
                    end else begin
                        result <= {remainder, quotient};
                    end
                end else begin
                    result <= {remainder, quotient};
                end
                res_valid_reg <= 1;
            end else begin
                // Perform subtraction and update remainder and quotient
                // Fix: Correctly perform subtraction and update remainder and quotient
                if (remainder >= dvs_reg) begin
                    remainder <= remainder - dvs_reg;
                    quotient <= quotient + (1 << (7 - cnt));
                end
                // Step 8: Increment counter and shift remainder
                cnt <= cnt + 1;
                remainder <= {remainder[6:0], div_reg[7]}; // Shift remainder
            end
        end
        
        // Step 9: Result Validity Management
        if (rst || res_ready) begin
            // Step 10: Reset result validity
            res_valid_reg <= 0;
        end
    end
end

// Step 11: Assign result validity
assign res_valid = res_valid_reg;

// Fix: Add a timeout condition to prevent infinite loop
always @(posedge clk) begin
    if (start_cnt && cnt == 8) begin
        start_cnt <= 0;
        res_valid_reg <= 1;
    end
end

// Fix: Handle overflow condition
always @(posedge clk) begin
    if (start_cnt && (quotient > (1 << 8) - 1)) begin
        start_cnt <= 0;
        res_valid_reg <= 1;
        result <= 16'hFFFF; // Set result to maximum value
    end
end

endmodule