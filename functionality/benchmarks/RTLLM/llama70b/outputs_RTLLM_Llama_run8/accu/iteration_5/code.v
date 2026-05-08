module accu (
    input clk,
    input rst_n,
    input [7:0] data_in,
    input valid_in,
    output valid_out,
    output [9:0] data_out
);

// Declare internal signals
reg [9:0] accum_sum; // Initialize accum_sum to 0
reg [1:0] counter; // Initialize counter to 0
reg valid_out_reg; // Register to store the value of valid_out

// Implement the logic for accumulating the input data and generating the output
always @(posedge clk or negedge rst_n) begin
    // Implement the reset logic
    if (!rst_n) begin
        // Reset accum_sum, counter, and valid_out_reg to 0
        accum_sum <= 10'd0; 
        counter <= 2'd0; 
        valid_out_reg <= 1'b0; 
    end else begin
        // Fix: Check if valid_in is 1
        if (valid_in) begin
            // Accumulate the input data and increment the counter when valid_in is 1
            // Fix: Only accumulate the input data and increment the counter if valid_in is 1 and counter is less than 4
            if (counter < 2'd4) begin
                // Accumulate the input data
                accum_sum <= accum_sum + data_in; 
                // Increment the counter
                counter <= counter + 1'b1; 
            end
        end
        
        // Output the accumulated sum and set valid_out to 1 when the counter reaches 4
        // Fix: Set valid_out_reg to 1 only when counter reaches 4
        if (counter == 2'd4) begin
            // Set valid_out_reg to 1
            valid_out_reg <= 1'b1; 
        end else begin
            // Set valid_out_reg to 0
            valid_out_reg <= 1'b0; 
        end
        
        // Reset the counter and accum_sum when valid_out is 1
        // Fix: Reset valid_out_reg to 0 when it is set to 1
        if (valid_out_reg) begin
            // Reset the counter
            counter <= 2'd0; 
            // Reset the accum_sum
            accum_sum <= 10'd0; 
            // Reset valid_out_reg to 0
            valid_out_reg <= 1'b0; 
        end
    end
end

// Assign the accumulated sum to data_out
// Fix: Only assign data_out when valid_out_reg is 1
assign data_out = (valid_out_reg) ? accum_sum : 10'd0;

// Assign valid_out_reg to valid_out
assign valid_out = valid_out_reg;

endmodule