module accu(
    input clk,
    input rst_n,
    input [7:0] data_in,
    input valid_in,
    output reg valid_out,
    output reg [9:0] data_out
);

// Step 1: Define parameters and registers
parameter WIDTH = 8;
parameter ACCUM_WIDTH = 10;
reg [ACCUM_WIDTH-1:0] accu_sum; // register for accumulated sum
reg [1:0] counter; // counter for number of valid inputs

// Step 2: Reset and Initialization
always @(posedge clk or negedge rst_n) begin
    // Step 2: Initialize registers on reset
    if (!rst_n) begin
        accu_sum <= 'd0; // initialize accumulated sum to 0
        counter <= 'd0; // initialize counter to 0
        valid_out <= 'd0; // initialize valid_out to 0
        data_out <= 'd0; // initialize data_out to 0
    end
    else begin
        // Step 3: Accumulation Logic
        if (valid_in) begin
            // Fix: Accumulate data only when valid_in is 1 and counter is less than 4
            if (counter < 4) begin
                // Fix: Check for overflow before accumulating data
                if (accu_sum + data_in > 1023) begin
                    // Fix: Handle overflow by wrapping around to 0
                    accu_sum <= (accu_sum + data_in) % 1024; // add data_in to accumulated sum and wrap around if necessary
                end
                else begin
                    accu_sum <= accu_sum + data_in; // add data_in to accumulated sum
                end
                counter <= counter + 1; // increment counter
            end
        end
        else begin
            // Fix: Reset accumulator when valid_in is 0
            accu_sum <= 'd0; // reset accumulated sum to 0
            counter <= 'd0; // reset counter to 0
        end

        // Step 4: Accumulation Completion Detection
        if (counter == 4) begin
            // Fix: Set valid_out to 1 and output accumulated sum when counter reaches 4
            valid_out <= 'd1; // set valid_out to 1
            data_out <= accu_sum; // output accumulated sum
            accu_sum <= 'd0; // reset accumulated sum
            counter <= 'd0; // reset counter
        end
        else begin
            // Fix: Reset valid_out to 0 when counter is not 4
            valid_out <= 'd0; // reset valid_out to 0
        end
    end
end

endmodule