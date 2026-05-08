module width_8to16(
    input clk,
    input rst_n,
    input valid_in,
    input [7:0] data_in,
    output reg valid_out,
    output reg [15:0] data_out
);

// Step 1: Define parameters and registers
reg [7:0] data_lock; // Register to store the first valid data
reg flag; // Flag signal to track whether the first valid data has been stored
reg prev_valid_in; // Register to store the previous valid_in signal, used to ensure that we have two consecutive valid inputs

// Step 2: Reset Logic
// On reset, indicated by !rst_n, clear the data_out register to 0, flag to 0, and valid_out to 0
always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        // Reset data_out to 0
        data_out <= 16'd0;
        // Reset flag to 0
        flag <= 1'b0;
        // Reset valid_out to 0
        valid_out <= 1'b0;
        // Reset prev_valid_in to 0
        prev_valid_in <= 1'b0;
    end
end

// Step 3: Data Storage and Concatenation
// Store the current valid_in signal and check for valid input data
always @(posedge clk) begin
    // Store the current valid_in signal
    prev_valid_in <= valid_in;
    
    // If the input is not valid, reset the flag and valid_out signals
    if (!valid_in) begin
        // Reset flag to 0
        flag <= 1'b0;
        // Reset valid_out to 0
        valid_out <= 1'b0;
    end else if (valid_in && !flag) begin
        // Store the input data in data_lock
        data_lock <= data_in;
        // Set the flag signal to 1
        flag <= 1'b1;
        // Reset valid_out to 0
        valid_out <= 1'b0;
    end else if (valid_in && flag && prev_valid_in) begin
        // Fix: If prev_valid_in is 1, concatenate the data and set valid_out to 1
        // This ensures that valid_out is only set to 1 after the second clock cycle when valid_in is 1 for two consecutive clock cycles
        data_out <= {data_lock, data_in};
        valid_out <= 1'b1;
        // Reset the flag signal to 0
        flag <= 1'b0;
    end else if (valid_in && flag && !prev_valid_in) begin
        // Fix: If prev_valid_in is 0, concatenate the data but do not set valid_out to 1
        data_out <= {data_lock, data_in};
        if(prev_valid_in == 1'b1) begin
            valid_out <= 1'b1;
        end
        else begin
            valid_out <= 1'b0;
        end
        // Reset the flag signal to 0
        flag <= 1'b0;
    end else begin
        // Reset valid_out to 0
        valid_out <= 1'b0;
    end
end

endmodule