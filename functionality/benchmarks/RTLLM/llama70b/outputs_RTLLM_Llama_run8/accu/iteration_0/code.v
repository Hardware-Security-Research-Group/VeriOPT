module accu (
    input clk,
    input rst_n,
    input [7:0] data_in,
    input valid_in,
    output valid_out,
    output [9:0] data_out
);

// Step 1: Declare internal signals to store the accumulated sum and a counter to keep track of the number of valid input data
reg [9:0] accum_sum; // Initialize accum_sum to 0
reg [1:0] counter; // Initialize counter to 0
reg valid_out_reg; // Register to store the value of valid_out

// Step 2: Implement the reset logic to reset the internal signals when rst_n is 0
always @(posedge clk or negedge rst_n) begin
    // Step 3: Implement the reset logic
    if (!rst_n) begin
        accum_sum <= 10'd0; // Reset accum_sum to 0
        counter <= 2'd0; // Reset counter to 0
        valid_out_reg <= 1'b0; // Reset valid_out_reg to 0
    end else begin
        // Step 4: Accumulate the input data and increment the counter when valid_in is 1
        if (valid_in) begin
            if (counter < 2'd4) begin
                accum_sum <= accum_sum + data_in; // Accumulate the input data
                counter <= counter + 1'b1; // Increment the counter
            end
        end
        
        // Step 5: Output the accumulated sum and set valid_out to 1 when the counter reaches 4
        if (counter == 2'd4) begin
            valid_out_reg <= 1'b1; // Set valid_out_reg to 1
        end else begin
            valid_out_reg <= 1'b0; // Set valid_out_reg to 0
        end
        
        // Step 6: Reset the counter and accum_sum when valid_out is 1
        if (valid_out_reg) begin
            counter <= 2'd0; // Reset the counter
            accum_sum <= 10'd0; // Reset the accum_sum
        end
    end
end

// Step 7: Assign the accumulated sum to data_out
assign data_out = (valid_out_reg) ? accum_sum : 10'd0;

// Step 8: Assign valid_out_reg to valid_out
assign valid_out = valid_out_reg;

endmodule