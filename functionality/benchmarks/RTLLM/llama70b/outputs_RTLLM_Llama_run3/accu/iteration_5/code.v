module accu (
    input clk,
    input rst_n,
    input [7:0] data_in,
    input valid_in,
    output reg valid_out,
    output reg [9:0] data_out
);

reg [1:0] count; 
reg [9:0] sum; 

always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        // Step 5: Implement the reset logic
        count <= 2'd0;
        sum <= 10'd0;
        valid_out <= 1'b0; // explicitly reset valid_out to 0 when rst_n is 0
        data_out <= 10'd0; // explicitly reset data_out to 0 when rst_n is 0
    end else begin
        // Step 3: Implement the logic for accumulating the input data
        if (valid_in) begin
            // Fix: check if count is less than 4 and accumulate data
            if (count < 2'd4) begin
                // increment the count register when valid_in is 1 and count is less than 4
                count <= count + 1'd1;
                // add the data_in to the sum register when valid_in is 1 and count is less than 4
                sum <= sum + data_in;
                valid_out <= 1'b0; // set valid_out to 0 when accumulating data
                data_out <= 10'd0; // set data_out to 0 when accumulating data
            end else begin
                // Step 4: Implement the logic for outputting the accumulated sum
                // Fix: output the accumulated sum including the current data_in
                data_out <= sum + data_in; 
                valid_out <= 1'b1; // set valid_out to 1 when outputting the accumulated sum
                count <= 2'd0; // reset the count register to 0 after outputting the accumulated sum
                sum <= 10'd0; // reset the sum register to 0 after outputting the accumulated sum
            end
        end else begin
            // Fix: preserve count and sum when valid_in is 0
            count <= count;
            sum <= sum;
            valid_out <= 1'b0; // set valid_out to 0 when not accumulating or outputting data
            data_out <= 10'd0; // set data_out to 0 when not accumulating or outputting data
        end
    end
end

always @(posedge clk) begin
    // Fix: reset valid_out to 0 after one clock cycle
    if (valid_out) begin
        valid_out <= 1'b0; // reset valid_out to 0 after one clock cycle
    end
end

endmodule