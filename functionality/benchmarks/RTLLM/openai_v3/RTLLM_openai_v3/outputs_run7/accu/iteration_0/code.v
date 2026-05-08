module accu (
    input clk,               // Clock input for synchronization
    input rst_n,             // Active-low reset signal
    input [7:0] data_in,     // 8-bit input data for addition
    input valid_in,          // Input signal indicating readiness for new data

    output reg valid_out,    // Output signal indicating when 4 input data accumulation is reached
    output reg [9:0] data_out // 10-bit output data representing the accumulated sum
);

    // Register to count the number of valid data inputs received
    reg [1:0] counter;
    
    // Register to store the accumulated sum of the data_in values
    reg [9:0] accumulator;

    // Step 3: Always block for synchronous operations
    always @(posedge clk or negedge rst_n) begin
        // Substep 3a: Reset condition
        if (!rst_n) begin
            counter <= 2'd0;         // Clear the counter
            accumulator <= 10'd0;    // Clear the accumulator
            valid_out <= 1'b0;       // Set valid_out to 0
            data_out <= 10'd0;       // Clear the data_out
        end else begin
            // Substep 3b: If valid_in is high, accumulate data
            if (valid_in) begin
                accumulator <= accumulator + data_in; // Add data_in to accumulator
                counter <= counter + 2'd1;           // Increment the counter

                // If counter reaches 3 (indicating four values accumulated)
                if (counter == 2'd3) begin
                    valid_out <= 1'b1;               // Set valid_out to 1
                    data_out <= accumulator + data_in; // Output the accumulated sum
                    counter <= 2'd0;                 // Reset the counter
                    accumulator <= 10'd0;            // Reset the accumulator
                end else begin
                    valid_out <= 1'b0;               // Ensure valid_out remains 0
                end
            end else begin
                valid_out <= 1'b0;                   // Ensure valid_out remains 0 when valid_in is low
            end
        end
    end

endmodule