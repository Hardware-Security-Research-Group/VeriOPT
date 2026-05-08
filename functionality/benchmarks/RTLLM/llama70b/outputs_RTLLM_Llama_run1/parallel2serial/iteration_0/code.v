// Step 1: Declare the module
module parallel2serial (
    input clk, 
    input rst_n, 
    input [3:0] d, 
    output valid_out, 
    output dout
);

// Step 2: Define the internal registers
reg [1:0] cnt; // counter register
reg [3:0] data; // data register
reg valid; // valid signal
reg valid_d; // valid signal for input d

// Step 3: Reset logic
always @(posedge clk or negedge rst_n) begin
    // Step 3.1: Reset the internal registers when the reset signal rst_n is low
    if (!rst_n) begin
        cnt <= 2'd0; // reset counter to 0
        data <= 4'd0; // reset data register to 0
        valid <= 1'b0; // reset valid signal to 0
        valid_d <= 1'b0; // reset valid signal for input d to 0
    end else begin
        // Step 4: Counter logic
        // Step 4.1: Increment the counter cnt by 1 on each clock cycle when the reset signal rst_n is high and the counter is not at its maximum value
        if (cnt == 2'd3) begin
            // Step 4.2: Reset the counter to 0 when it reaches its maximum value
            cnt <= 2'd0; 
        end else begin
            // Step 4.3: Increment the counter by 1
            cnt <= cnt + 1'b1; // increment counter by 1
        end

        // Step 5: Data register logic
        // Step 5.1: Update the data register data with the parallel input d when the counter cnt is 3 and the input d is valid
        if (cnt == 2'd3 && valid_d) begin
            data <= d; // update data register with parallel input
        end else begin
            // Step 5.2: Shift the data register data one bit to the left with the most significant bit shifted to the least significant bit on each clock cycle
            data <= {data[2:0], data[3]}; // shift data register one bit to the left
        end

        // Step 6: Valid signal logic
        // Step 6.1: Set the valid signal valid to 1 when the counter cnt is 3 and the input d is valid
        if (cnt == 2'd3 && valid_d) begin
            valid <= 1'b1; // set valid signal to 1
        end else begin
            valid <= 1'b0; // set valid signal to 0
        end

        // Step 7: Valid signal for input d logic
        // Step 7.1: Set the valid signal for input d to 1 when the input d is valid
        valid_d <= 1'b1; // assume input d is always valid
    end
end

// Step 8: Serial output logic
// Step 8.1: Assign the most significant bit of the data register data to the serial output dout when the valid signal valid is 1
assign valid_out = valid; // assign valid signal to output
assign dout = valid ? data[3] : 1'b0; // assign most significant bit of data register to output when valid signal is 1

endmodule