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
reg valid_out_next; 
reg valid_out_reg; 

// Fix: Added a new reg variable valid_out_reg to keep track of whether the valid_out signal should be set to 1
always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        // Initialize all signals to 0 when rst_n is 0
        accumulated_sum <= 10'd0;
        counter <= 2'd0;
        valid_out <= 1'b0;
        data_out <= 10'd0;
        output_valid <= 1'b0;
        output_valid_next <= 1'b0;
        valid_out_next <= 1'b0;
        valid_out_reg <= 1'b0;
    end else begin
        // Update output_valid_next signal
        if (valid_in && counter == 2'd3) begin
            // Set output_valid_next to 1 when counter reaches 3
            output_valid_next <= 1'b1;
        end else begin
            // Set output_valid_next to 0 otherwise
            output_valid_next <= 1'b0;
        end
        
        // Update output_valid signal
        output_valid <= output_valid_next;
        
        // Update valid_out_next signal
        if (output_valid) begin
            // Set valid_out_next to 1 when output_valid is 1
            valid_out_next <= 1'b1;
        end else begin
            // Set valid_out_next to 0 otherwise
            valid_out_next <= 1'b0;
        end
        
        // Update valid_out signal
        if (valid_out_next && !valid_out_reg) begin
            // Set valid_out_reg to 1 and valid_out to 1 when valid_out_next is 1 and valid_out_reg is 0
            valid_out_reg <= 1'b1;
            valid_out <= 1'b1;
        end else if (!output_valid) begin
            // Set valid_out_reg to 0 and valid_out to 0 when output_valid is 0
            valid_out_reg <= 1'b0;
            valid_out <= 1'b0;
        end else if (valid_out_reg) begin
            // Keep valid_out at 1 when valid_out_reg is 1
            valid_out <= 1'b1;
        end
        
        // Accumulate input data and increment counter
        if (valid_in) begin
            if (counter == 2'd3) begin
                // Output the accumulated sum and reset counter and accumulated sum when counter reaches 3
                data_out <= accumulated_sum;
                counter <= 2'd0;
                accumulated_sum <= 10'd0;
            end else begin
                // Accumulate the input data and increment the counter
                accumulated_sum <= accumulated_sum + data_in;
                counter <= counter + 1'b1;
            end
        end
    end
end

endmodule