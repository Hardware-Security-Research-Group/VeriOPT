module accu (
    input clk,
    input rst_n,
    input [7:0] data_in,
    input valid_in,
    output reg valid_out,
    output reg [9:0] data_out
);

    // Define parameters
    parameter DATA_WIDTH = 8;
    parameter ACCUM_WIDTH = 10;

    // Registers to store accumulated sum and count of inputs
    reg [ACCUM_WIDTH-1:0] sum_reg; // Register for sum
    reg [1:0] count; // Register for counting inputs

    // Always block for synchronous operations
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            // Reset condition: Initialize registers
            sum_reg <= 0;
            count <= 0;
            valid_out <= 0;
            data_out <= 0;
        end else begin
            if (valid_in) begin
                // Accumulate data and increment count
                sum_reg <= sum_reg + data_in;
                count <= count + 1;

                // Check if four data inputs have been accumulated
                if (count == 3) begin
                    valid_out <= 1; // Set valid output to indicate completion
                    data_out <= sum_reg + data_in; // Output the final sum
                    count <= 0; // Reset count after four inputs
                    sum_reg <= 0; // Reset sum after producing valid output
                end else begin
                    valid_out <= 0; // Maintain valid output low if not completed
                end
            end else begin
                valid_out <= 0; // Ensure valid_out is low if valid_in is not asserted
            end
        end
    end

endmodule