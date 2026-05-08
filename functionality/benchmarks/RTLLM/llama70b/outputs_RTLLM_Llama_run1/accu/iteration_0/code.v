module accu (
    input           clk,
    input           rst_n,
    input   [7:0]   data_in,
    input           valid_in,
    output          valid_out,
    output  [9:0]   data_out
);

// Step 1: Declare the module with the specified input and output ports
// (Already done in the module declaration above)

// Step 2: Declare signals and registers
reg [1:0] counter; // Counter to keep track of the number of valid input data
reg [9:0] accumulator; // Register to accumulate the sum of the input data

// Step 3: Implement reset logic
// Reset the counter and accumulator when rst_n is low
always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        // Reset the counter and accumulator
        counter <= 2'd0;
        accumulator <= 10'd0;
    end else begin
        // Step 4: Implement counter logic
        // Increment the counter when valid_in is high
        if (valid_in) begin
            if (counter == 2'd3) begin
                // Reset the counter after 4 valid inputs
                counter <= 2'd0;
            end else begin
                counter <= counter + 1'b1;
            end
        end
        
        // Step 5: Implement accumulator logic
        // Add new data_in to the accumulator when valid_in is high
        if (valid_in) begin
            if (counter == 2'd3) begin
                // Reset the accumulator after 4 valid inputs
                accumulator <= 10'd0;
            end else begin
                accumulator <= accumulator + data_in;
            end
        end
    end
end

// Step 6: Implement output logic
// Set valid_out to 1 when the counter reaches 4
// Set data_out to the accumulated sum when valid_out is 1
always @(posedge clk) begin
    // Step 7: Implement sequential logic
    // Use always block to implement the sequential logic for the output signals
    if (counter == 2'd3) begin
        // Set valid_out to 1 when the counter reaches 4
        valid_out <= 1'b1;
        // Set data_out to the accumulated sum
        data_out <= accumulator;
    end else begin
        // Set valid_out to 0 in all other cases
        valid_out <= 1'b0;
    end
end

endmodule