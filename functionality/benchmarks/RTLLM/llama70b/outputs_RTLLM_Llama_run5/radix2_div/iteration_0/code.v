module radix2_div(
    input clk,
    input rst,
    input sign,
    input [7:0] dividend,
    input [7:0] divisor,
    input opn_valid,
    output res_valid,
    input res_ready,
    output [15:0] result
);

// Step 1: Declare the Module and Parameters
parameter DIV_WIDTH = 8;
parameter RESULT_WIDTH = 16;

// Step 2: Initialize Registers and Signals
reg [DIV_WIDTH-1:0] div_reg; // Register to store the dividend
reg [DIV_WIDTH-1:0] dvs_reg; // Register to store the divisor
reg [RESULT_WIDTH-1:0] sr; // Shift register to hold the dividend shifted left by one bit
reg [RESULT_WIDTH-1:0] neg_divisor; // Signal to store the negated absolute value of the divisor
reg [2:0] cnt; // Counter to track the division steps
reg start_cnt; // Flag to indicate the start of the division process
reg res_valid_reg; // Register to manage result validity

// Step 3: Operation Start Logic
always @(posedge clk or negedge rst) begin
    if (~rst) begin
        // Reset all registers and signals
        div_reg <= 0;
        dvs_reg <= 0;
        sr <= 0;
        neg_divisor <= 0;
        cnt <= 0;
        start_cnt <= 0;
        res_valid_reg <= 0;
    end else begin
        // Operation Start Logic
        if (opn_valid && !res_valid_reg) begin
            // Step 4: Save inputs and initialize registers
            // Step 5: Check for division by zero
            if (divisor == 0) begin
                // Handle division by zero
                result <= 16'd0;
                res_valid_reg <= 1;
            end else begin
                div_reg <= dividend;
                dvs_reg <= divisor;
                // Step 6: Determine signed or unsigned division
                if (sign) begin
                    // Signed division
                    if (dividend[7] == 1'b1) begin
                        div_reg <= ~dividend + 1;
                    end
                    if (divisor[7] == 1'b1) begin
                        dvs_reg <= ~divisor + 1;
                    end
                end
                sr <= {1'b0, dividend}; // Shift left by one bit
                neg_divisor <= ~divisor + 1; // Two's complement
                cnt <= 1;
                start_cnt <= 1;
            end
        end
        
        // Step 7: Division Process Logic
        if (start_cnt) begin
            // Step 8: Check if division is complete
            if (cnt == 8) begin // Division complete
                // Step 9: Update result and clear flags
                cnt <= 0;
                start_cnt <= 0;
                // Update result
                result <= {sr[15:8], sr[7:0]};
                res_valid_reg <= 1;
            end else begin
                // Perform subtraction and update SR
                // Step 10: Perform subtraction
                if (sr[15:8] >= {8'd0, dvs_reg}) begin
                    // Step 11: Update SR with subtraction result and set carry-out
                    sr <= {sr[15:8] - {8'd0, dvs_reg}, 1'b1}; 
                end else begin
                    // Step 12: Update SR without subtraction and clear carry-out
                    sr <= {sr[15:8], 1'b0}; 
                end
                // Step 13: Increment counter
                cnt <= cnt + 1;
                // Step 14: Shift SR for next iteration
                sr <= {sr[7:0], 1'b0};
            end
        end
        
        // Step 15: Result Validity Management
        if (rst || res_ready) begin
            // Step 16: Reset result validity
            res_valid_reg <= 0;
        end
    end
end

// Step 17: Assign result validity
assign res_valid = res_valid_reg;

endmodule