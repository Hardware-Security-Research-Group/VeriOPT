module accu (
    input clk,
    input rst_n,
    input [7:0] data_in,
    input valid_in,
    output reg valid_out,
    output reg [9:0] data_out
);

// Step 1: Declare the module and its ports
// Already declared above

// Step 2: Initialize variables and counters
reg [1:0] counter; // counter to keep track of the number of valid input data received
reg [9:0] accumulated_sum; // register to store the accumulated sum of the input data

// Step 3: Implement the accumulation logic
always @(posedge clk or negedge rst_n) begin
    // Step 4: Reset logic
    if (!rst_n) begin
        // Reset the counter and the accumulated sum register to 0
        counter <= 0;
        accumulated_sum <= 0;
        valid_out <= 0;
    end else if (valid_in) begin
        // Check if the counter is less than 4
        if (counter < 4) begin
            // Increment the counter and add the current input data to the accumulated sum
            counter <= counter + 1;
            accumulated_sum <= accumulated_sum + data_in;
        end else if (counter == 4) begin
            // Output the accumulated sum and set valid_out to 1
            valid_out <= 1;
            // Reset the counter and the accumulated sum register to 0
            counter <= 0;
            accumulated_sum <= 0;
        end
    end else begin
        // Set valid_out to 0 when no valid input data is received
        valid_out <= 0;
    end
end

// Step 5: Implement the output logic
always @(*) begin
    // Output the accumulated sum when the counter is equal to 4
    if (counter == 4) begin
        data_out <= accumulated_sum;
    end else begin
        data_out <= 0;
    end
end

// Step 6: Implement the clock synchronization
// Already implemented in the always block above

endmodule