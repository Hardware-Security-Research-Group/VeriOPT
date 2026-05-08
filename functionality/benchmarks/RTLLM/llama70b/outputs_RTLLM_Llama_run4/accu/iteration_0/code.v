module accu (
    input clk,
    input rst_n,
    input [7:0] data_in,
    input valid_in,
    output valid_out,
    output [9:0] data_out
);

// Step 1: Define the internal signals and variables
reg [9:0] accumulated_sum; // Register to store the accumulated sum
reg [1:0] counter; // Counter to keep track of the number of valid input data

// Step 2: Implement the reset logic
always @(posedge clk or negedge rst_n) begin
    // Step 3: Reset the accumulated sum, counter, and valid_out to their initial values when rst_n is 0
    if (!rst_n) begin
        accumulated_sum <= 10'd0;
        counter <= 2'd0;
        valid_out <= 1'b0;
    end else begin
        // Step 4: Implement the accumulation logic
        if (valid_in) begin
            // Step 5: Add the current data_in to the accumulated sum and increment the counter
            if (counter == 2'd3) begin
                // Step 6: Output the accumulated sum when the counter reaches 4 and reset the counter and accumulated sum
                valid_out <= 1'b1;
                data_out <= accumulated_sum;
                counter <= 2'd0;
                accumulated_sum <= 10'd0;
            end else begin
                accumulated_sum <= accumulated_sum + data_in;
                counter <= counter + 1'b1;
                valid_out <= 1'b0;
            end
        end else begin
            // Step 7: Set valid_out to 0 when the counter is less than 4 or when the accumulated sum is not being output
            valid_out <= 1'b0;
        end
    end
end

endmodule