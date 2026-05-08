module accu (
    input clk,
    input rst_n,
    input [7:0] data_in,
    input valid_in,
    output valid_out,
    output [9:0] data_out
);

// Step 1: Initialize variables and signals
reg [1:0] counter; // counter to keep track of the number of valid input data received
reg [9:0] accumulated_sum; // register to store the accumulated sum
reg valid_out_reg; // flag to indicate when the accumulated sum is ready to be output
reg [9:0] data_out_reg; // register to store the output data

// Step 2: Handle reset condition
always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        // Reset the counter, accumulated sum, and flag
        counter <= 0;
        accumulated_sum <= 0;
        valid_out_reg <= 0;
        data_out_reg <= 0;
    end else begin
        // Step 3: Check for valid input data
        if (valid_in) begin
            if (counter < 4) begin
                // Increment the counter and add the input data to the accumulated sum
                counter <= counter + 1;
                accumulated_sum <= accumulated_sum + data_in;
            end else begin
                // Fix: Do not increment counter or accumulated sum when counter is 4
                counter <= counter;
                accumulated_sum <= accumulated_sum;
            end
        end

        // Step 4: Check if 4 valid input data have been received
        if (counter == 4 && valid_in) begin
            // Set the flag to indicate that the accumulated sum is ready to be output
            // Fix: Set valid_out_reg to 1, store accumulated sum in data_out_reg, and reset counter
            valid_out_reg <= 1;
            data_out_reg <= accumulated_sum;
            counter <= 0; // reset counter
        end else if (valid_out_reg && !valid_in) begin
            // Reset the flag after it is set to 1
            valid_out_reg <= 0;
        end else begin
            valid_out_reg <= valid_out_reg;
        end

        // Step 5: Check if valid_out is 1 and valid_in is 0
        if (valid_out_reg && !valid_in) begin
            // Reset the flag after it is set to 1
            valid_out_reg <= 0;
            accumulated_sum <= 0; // reset accumulated sum
        end
    end
end

// Step 6: Assign output signals
// Fix: Assign valid_out and data_out from valid_out_reg and data_out_reg
assign valid_out = valid_out_reg;
assign data_out = (valid_out_reg) ? data_out_reg : 0;

endmodule