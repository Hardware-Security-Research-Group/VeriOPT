module accu (
    input clk,
    input rst_n,
    input [7:0] data_in,
    input valid_in,
    output reg valid_out,
    output reg [9:0] data_out
);

// Step 1: Declare the module and its ports
// (declared above)

// Step 2: Define the necessary registers and wires
reg [1:0] count; // register to keep track of the number of valid input data received
reg [9:0] sum; // register to store the accumulated sum of the input data

// Step 3: Implement the logic for accumulating the input data
always @(posedge clk or negedge rst_n) begin
    // Step 5: Implement the reset logic
    if (!rst_n) begin
        // reset the count and sum registers to 0 when rst_n is 0
        count <= 2'd0;
        sum <= 10'd0;
        valid_out <= 1'b0;
    end else begin
        // Step 3: Implement the logic for accumulating the input data
        if (valid_in && count < 2'd4) begin
            // increment the count register when valid_in is 1 and count is less than 4
            count <= count + 1'd1;
            // add the data_in to the sum register when valid_in is 1 and count is less than 4
            sum <= sum + data_in;
        end else if (valid_out) begin
            // Step 6: Implement the logic for resetting the count and sum registers after outputting the accumulated sum
            count <= 2'd0;
            sum <= 10'd0;
        end
    end
end

// Step 4: Implement the logic for outputting the accumulated sum
always @(posedge clk) begin
    // set valid_out to 1 when count is equal to 4
    if (count == 2'd4) begin
        valid_out <= 1'b1;
        data_out <= sum;
    end else begin
        valid_out <= 1'b0;
    end
end

endmodule