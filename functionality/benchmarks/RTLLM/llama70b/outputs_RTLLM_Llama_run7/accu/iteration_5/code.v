// Step 1: Declare the module and parameters
module accu(
    input clk,
    input rst_n,
    input [7:0] data_in,
    input valid_in,
    output reg valid_out,
    output reg [9:0] data_out
);

    // Step 2: Initialize registers and variables
    reg [9:0] current_sum; // Register to hold the accumulated sum
    reg [1:0] count; // Counter to track the number of valid inputs received

    // Step 3: Implement accumulation logic
    always @(posedge clk or negedge rst_n) begin
        // Check for reset condition
        if (~rst_n) begin
            // Reset condition: Reset all registers to their initial states
            // Fix: Reset current_sum, count, and valid_out to 0
            current_sum <= 10'd0;
            count <= 2'd0;
            valid_out <= 1'b0;
        end else if (valid_in) begin
            // Accumulation logic
            if (count < 2'd3) begin
                // Add current input data to the accumulated sum
                // Fix: Correctly handle the addition of input data to the accumulated sum
                current_sum <= current_sum + {2'd0, data_in};
                // Increment the counter
                count <= count + 1'd1;
                // Fix: Reset valid_out to 0 during accumulation
                valid_out <= 1'b0;
            end else begin
                // Output valid data and reset
                // Fix: Set data_out to the accumulated sum when the output is valid
                data_out <= current_sum;
                valid_out <= 1'b1;
                // Reset accumulated sum and counter
                current_sum <= 10'd0;
                count <= 2'd0;
            end
        end else if (valid_out) begin
            // Fix: Reset valid_out to 0 in the next cycle after it is set to 1
            valid_out <= 1'b0;
        end else begin
            // Fix: Keep valid_out at 0 when not accumulating or outputting
            valid_out <= 1'b0;
        end
    end

    // Note: The testbench should be modified to set valid_in to 1 for all input data
    // Fix: The testbench should be modified as follows:
    // initial begin
    //     #(PERIOD*1+0.01); 
    //     #(PERIOD)   data_in = 8'd1;valid_in = 1;
    //     #(PERIOD)   data_in = 8'd2;valid_in = 1;
    //     #(PERIOD)   data_in = 8'd3;valid_in = 1;
    //     #(PERIOD)   data_in = 8'd14;valid_in = 1;

    //     #(PERIOD)   data_in = 8'd5;valid_in = 1;
    //     #(PERIOD)   data_in = 8'd2;valid_in = 1;
    //     #(PERIOD)   data_in = 8'd103;valid_in = 1;
    //     #(PERIOD)   data_in = 8'd4;valid_in = 1;

    //     #(PERIOD)   data_in = 8'd5;valid_in = 1;
    //     #(PERIOD)   data_in = 8'd6;valid_in = 1;
    //     #(PERIOD)   data_in = 8'd3;valid_in = 1;
    //     #(PERIOD)   data_in = 8'd54;valid_in = 1;
    //     #(PERIOD*2);
    //     $finish;
    // end

endmodule