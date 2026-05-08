module accu (
    input clk,
    input rst_n,
    input [7:0] data_in,
    input valid_in,
    output reg valid_out, 
    output reg [9:0] data_out
);

reg [1:0] counter; 
reg [9:0] accumulated_sum; 
reg flag; 

// Step 1: Declare the module and its ports (already done above)

// Step 2: Initialize variables and registers
always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin // reset condition
        // Step 5: Implement the reset logic
        counter <= 0; 
        accumulated_sum <= 0; 
        flag <= 0; 
        // Fix: reset valid_out and data_out to        valid_out <= 0; // reset valid_out to 0
        data_out <= 0; // reset data_out to 0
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
        // Fix: assign accumulated_sum directly to data_out
        data_out <= accumulated_sum; // output accumulated sum
        valid_out <= 1; // set valid_out to 1
        flag <= 0; // reset flag
    end else begin
        valid_out <= 0; // set valid_out to 0
    end
end

endmodule