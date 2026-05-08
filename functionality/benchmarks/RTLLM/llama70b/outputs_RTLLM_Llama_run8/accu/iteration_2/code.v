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

always @(posedge clk or negedge rst_n) begin
    // Implement the reset logic
    if (!rst_n) begin
        accum_sum <= 10'd0; // Reset accum_sum to 0
        counter <= 2'd0; // Reset counter to 0
        valid_out_reg <= 1'b0; // Reset valid_out_reg to 0
    end else begin
        // Accumulate the input data and increment the counter when valid_in is 1
        // Fix: Only accumulate the input data and increment the counter if valid_in is 1 and counter is less than 4
        if (valid_in && counter < 2'd4) begin
            accum_sum <= accum_sum + data_in; // Accumulate the input data
            counter <= counter + 1'b1; // Increment the counter
        end
        
        // Output the accumulated sum and set valid_out to 1 when the counter reaches 4
        // Fix: Set valid_out_reg to 1 only when counter reaches 4
        if (counter == 2'd4) begin
            valid_out_reg <= 1'b1; // Set valid_out_reg to 1
        end else begin
            valid_out_reg <= 1'b0; // Set valid_out_reg to 0
        end
        
        // Reset the counter and accum_sum when valid_out is 1
        // Fix: Reset valid_out_reg to 0 when it is set to 1
        if (valid_out_reg) begin
            counter <= 2'd0; // Reset the counter
            accum_sum <= 10'd0; // Reset the accum_sum
            valid_out_reg <= 1'b0; // Reset valid_out_reg to 0
        end
    end
end

// Assign the accumulated sum to data_out
// Fix: Only assign data_out when valid_out_reg is 1
assign data_out = (valid_out_reg) ? accum_sum : 10'd0;

// Assign valid_out_reg to valid_out
assign valid_out = valid_out_reg;

endmodule