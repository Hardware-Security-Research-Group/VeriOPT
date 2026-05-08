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
reg [1:0] counter = 0; // counter to keep track of the number of valid input data received
reg [9:0] accumulated_sum = 0; // register to store the accumulated sum of the input data

// Step 3: Implement the accumulation logic
always @(posedge clk or negedge rst_n) begin
    // Step 4: Reset logic
    if (!rst_n) begin
        // Reset the counter and the accumulated sum register to 0
        counter <= 0;
        accumulated_sum <= 0;
        valid_out <= 0;
        data_out <= 0;
    end else if (!valid_in) begin
        // Fix: reset the counter and the accumulated sum register to 0 when valid_in is 0
        counter <= 0;
        accumulated_sum <= 0;
        valid_out <= 0;
    end else begin
        // Check if the counter is less than 4
        if (counter < 4) begin
            // Increment the counter and add the current input data to the accumulated sum
            counter <= counter + 1;
            accumulated_sum <= accumulated_sum + data_in;
            valid_out <= 0;
            // Fix: do not reset data_out when valid_in is 1 and counter is less than 4
            // data_out is not reset here
        end else if (counter == 4) begin
            // Output the accumulated sum and set valid_out to 1
            valid_out <= 1;
            data_out <= accumulated_sum;
            // Reset the counter and the accumulated sum register to 0
            counter <= 0;
            accumulated_sum <= 0;
        end
    end
end

// Step 6: Implement the clock synchronization
// The clock synchronization is implemented in the always block above

endmodule