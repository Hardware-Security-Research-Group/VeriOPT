module accu (
    input clk,
    input rst_n,
    input [7:0] data_in,
    input valid_in,
    output valid_out,
    output [9:0] data_out
);
// Step 1: Declare the module and its ports (already done above)

// Step 2: Initialize variables and registers
reg [1:0] counter; // counter to keep track of the number of valid input data received
reg [9:0] accumulated_sum; // register to store the accumulated sum
reg flag; // flag to indicate when the accumulated sum is ready to be output

// Step 3: Implement the accumulation logic
always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin // reset condition
        // Step 5: Implement the reset logic
        counter <= 0; // reset counter to 0
        accumulated_sum <= 0; // reset accumulated sum to 0
        flag <= 0; // reset flag to 0
    end else if (valid_in) begin // valid input data
        // increment counter and add input data to accumulated sum
        if (counter == 0) begin
            accumulated_sum <= data_in;
            counter <= counter + 1;
        end else if (counter == 1) begin
            accumulated_sum <= accumulated_sum + data_in;
            counter <= counter + 1;
        end else if (counter == 2) begin
            accumulated_sum <= accumulated_sum + data_in;
            counter <= counter + 1;
        end else if (counter == 3) begin
            accumulated_sum <= accumulated_sum + data_in;
            counter <= 0; // reset counter to 0
            flag <= 1; // set flag to indicate accumulated sum is ready
        end
    end
end

// Step 4: Implement the output logic
always @(posedge clk) begin
    if (flag) begin // accumulated sum is ready
        data_out <= accumulated_sum; // output accumulated sum
        valid_out <= 1; // set valid_out to 1
        flag <= 0; // reset flag
    end else begin
        valid_out <= 0; // set valid_out to 0
    end
end

endmodule