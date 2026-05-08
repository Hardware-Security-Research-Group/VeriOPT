`timescale 1ns/1ns

module radix2_div (
    input clk,
    input rst,
    input [7:0] dividend,
    input [7:0] divisor,
    input sign,
    input opn_valid,
    input res_ready, // Added res_ready port to the module
    output reg res_valid,
    output reg [15:0] result
);

// Parameters
parameter WIDTH = 8;

// Registers and Wires
reg [2*WIDTH:0] SR; // Shift register for division
reg [WIDTH-1:0] NEG_DIVISOR; // Register to hold negated divisor
reg [3:0] cnt; // Counter for tracking division steps
reg start_cnt; // Flag to start the division process
reg [2*WIDTH-1:0] result_reg; // Register to store final result
reg res_valid_reg; // Register to indicate result validity

// Step 2: Input Handling and Initialization
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Reset all variables
        SR <= 0;
        cnt <= 0;
        start_cnt <= 0;
        res_valid_reg <= 0;
    end else if (opn_valid && !res_valid_reg) begin
        // Initialize the shift register and other variables
        SR <= {dividend, 1'b0};  // Load dividend shifted left by 1 bit
        NEG_DIVISOR <= ~divisor + 1'b1;  // Negate divisor
        cnt <= 1;
        start_cnt <= 1;
    end
end

// Step 3: Division Process
always @(posedge clk) begin
    if (start_cnt) begin
        if (cnt == 8) begin
            // Division complete
            cnt <= 0;
            start_cnt <= 0;
            result_reg <= SR[2*WIDTH-1:0];  // Extract remainder and quotient
            res_valid_reg <= 1;
        end else begin
            // Continue division
            cnt <= cnt + 1;
            // Subtract and update SR
            SR = {SR[2*WIDTH-2:0], 1'b0};  // Shift left
            {SR[2*WIDTH:WIDTH], SR[WIDTH-1:0]} = (SR[2*WIDTH:WIDTH] + NEG_DIVISOR);
            SR[0] = ~SR[2*WIDTH];  // Insert carry-out
        end
    end
end

// Step 4: Output Handling
always @(posedge clk or posedge rst) begin
    if (rst) begin
        res_valid <= 0;
        result <= 0;
    end else if (res_ready) begin // Use res_ready to manage output
        res_valid <= res_valid_reg;
        result <= result_reg;
        if (res_valid_reg) begin
            res_valid_reg <= 0; // Clear valid flag once result is consumed
        end
    end
end

endmodule