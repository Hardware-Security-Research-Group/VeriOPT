module accu (
    input clk,
    input rst_n,
    input [7:0] data_in,
    input valid_in,
    output reg valid_out,
    output reg [9:0] data_out
);

// Implementation Step 1: Module Declaration
// (already done in the module declaration above)

// Implementation Step 2: Internal Signal Declaration
reg [9:0] sum; // 10-bit signal to store the accumulated sum
reg [1:0] count; // 2-bit signal to keep track of the number of valid input data
reg reset_sum; // signal to reset the sum and count signals

// Implementation Step 3: Reset Logic
always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        // Reset the internal signals when rst_n is low
        sum <= 10'd0;
        count <= 2'd0;
        valid_out <= 1'b0;
        reset_sum <= 1'b0;
    end
end

// Implementation Step 4: Accumulation Logic
always @(posedge clk) begin
    if (valid_in) begin
        // Fix: Only accumulate values when valid_in is high
        if (count < 2'd4) begin
            // Add the current data_in to the sum signal
            sum <= sum + data_in;
            // Increment the count signal when a new valid input data is received
            count <= count + 1'b1;
        end
    end else begin
        // Do nothing when valid_in is low
    end
    // Fix: Reset the sum and count signals when reset_sum is high
    if (reset_sum) begin
        sum <= 10'd0;
        count <= 2'd0;
        reset_sum <= 1'b0; // Fix: Reset reset_sum to low after resetting sum and count
    end
end

// Implementation Step 5: Output Logic
always @(posedge clk) begin
    if (count == 2'd4) begin
        // Output the accumulated sum on data_out and set valid_out to high for one cycle
        data_out <= sum;
        valid_out <= 1'b1;
        // Fix: Set reset_sum to high to reset the sum and count signals
        reset_sum <= 1'b1;
    end else if(reset_sum) begin
        valid_out <= 1'b0;
        reset_sum <= 1'b0;
    end else begin
        valid_out <= 1'b0;
    end
end

endmodule