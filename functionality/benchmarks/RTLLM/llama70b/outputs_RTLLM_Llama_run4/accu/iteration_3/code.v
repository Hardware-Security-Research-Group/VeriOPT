module accu (
    input clk,
    input rst_n,
    input [7:0] data_in,
    input valid_in,
    output reg valid_out,
    output reg [9:0] data_out
);

reg [9:0] accumulated_sum; 
reg [1:0] counter; 
reg output_valid; 
reg output_valid_next; 

// Fix: Added a new reg variable output_valid_next to keep track of whether the accumulated sum has been output
always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        // Initialize accumulated_sum, counter, valid_out, data_out, output_valid, and output_valid_next to 0 when rst_n is 0
        accumulated_sum <= 10'd0;
        counter <= 2'd0;
        valid_out <= 1'b0;
        data_out <= 10'd0;
        output_valid <= 1'b0;
        output_valid_next <= 1'b0;
    end else begin
        if (valid_in) begin
            if (counter == 2'd3) begin
                // Output the accumulated sum and set output_valid_next to 1 when counter reaches 3
                data_out <= accumulated_sum;
                counter <= 2'd0;
                accumulated_sum <= 10'd0;
                output_valid_next <= 1'b1; // Fix: Set output_valid_next to 1 when the accumulated sum is output
            end else begin
                // Accumulate the input data and increment the counter
                accumulated_sum <= accumulated_sum + data_in;
                counter <= counter + 1'b1;
                output_valid_next <= 1'b0;
            end
        end else begin
            // Set output_valid_next to 0 when valid_in is 0
            output_valid_next <= 1'b0;
        end
        // Fix: Update output_valid with the value of output_valid_next
        output_valid <= output_valid_next;
        if (output_valid) begin
            // Set valid_out to 1 when output_valid is 1
            valid_out <= 1'b1;
            // Fix: Set output_valid_next to 0 after one clock cycle
            output_valid_next <= 1'b0;
        end else begin
            // Set valid_out to 0 when output_valid is 0
            valid_out <= 1'b0;
        end
    end
end

endmodule