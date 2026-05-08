module accu (
    input clk,
    input rst_n,
    input [7:0] data_in,
    input valid_in,
    output reg valid_out,
    output reg [9:0] data_out
);

    reg [9:0] sum;        // Register to hold the accumulated sum
    reg [1:0] count;      // Register to count the number of valid inputs (0 to 3)
    
    // Initialize registers on reset and clock
    always @(negedge rst_n or posedge clk) begin
        if (!rst_n) begin
            sum <= 10'd0;            // Ensure sum is reset
            count <= 2'd0;           // Ensure count is reset
            valid_out <= 1'b0;       // Ensure valid_out is reset
            data_out <= 10'd0;       // Ensure data_out is reset
        end else begin
            if (valid_in) begin
                sum <= sum + data_in;     // Accumulate the input data into sum
                count <= count + 1'b1;    // Increment the count of valid inputs
                
                // Output Logic
                if (count == 2'd3) begin
                    data_out <= sum;      // Output the accumulated sum
                    valid_out <= 1'b1;    // Set valid_out signal for one cycle
                    count <= 2'd0;        // Reset count for the next accumulation cycle
                    sum <= 10'd0;         // Reset sum for the next accumulation cycle
                end else begin
                    valid_out <= 1'b0;    // Ensure valid_out is 0 until four inputs are processed
                end
            end else begin
                valid_out <= 1'b0;        // Ensure valid_out is 0 if valid_in is low
            end
        end
    end

endmodule