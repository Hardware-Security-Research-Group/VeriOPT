module accu (
    input clk,
    input rst_n,
    input [7:0] data_in,
    input valid_in,
    output reg valid_out,
    output reg [9:0] data_out
);

    // Step 2: Register Initialization
    reg [9:0] sum;        // Register to hold the accumulated sum
    reg [1:0] count;      // Register to count the number of valid inputs (0 to 3)
    reg valid_out_reg;    // Register to hold the valid_out signal

    // Step 2: Initialize registers on reset
    always @(negedge rst_n) begin
        if (!rst_n) begin
            sum <= 10'd0;
            count <= 2'd0;
            valid_out_reg <= 1'b0;
        end
    end

    // Step 3: Accumulation Logic
    always @(posedge clk) begin
        if (valid_in) begin
            sum <= sum + data_in;   // Accumulate the input data into sum
            count <= count + 1'b1;  // Increment the count of valid inputs

            // Step 4: Output Logic
            if (count == 2'd3) begin
                data_out <= sum;    // Output the accumulated sum
                valid_out_reg <= 1'b1; // Set valid_out signal for one cycle
                count <= 2'd0;      // Reset count for the next accumulation cycle
                sum <= 10'd0;       // Reset sum for the next accumulation cycle
            end else begin
                valid_out_reg <= 1'b0; // Ensure valid_out is 0 if not yet 4 inputs
            end
        end else begin
            valid_out_reg <= 1'b0; // Ensure valid_out is 0 if valid_in is low
        end
    end

    // Step 5: Assign valid_out register to output port
    assign valid_out = valid_out_reg;

endmodule