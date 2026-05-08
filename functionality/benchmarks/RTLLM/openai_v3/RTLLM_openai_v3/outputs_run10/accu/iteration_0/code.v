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
    reg [ACCUM_WIDTH-1:0] sum_reg; // Step 2: Declare register for sum
    reg [1:0] count; // Step 2: Declare register for counting inputs
    reg valid_out_reg; // Step 2: Declare register for valid output signal

    // Always block for synchronous operations
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            // Reset condition: Initialize registers
            sum_reg <= 0; // Step 2a: Initialize sum register
            count <= 0; // Step 2a: Initialize count register
            valid_out_reg <= 0; // Step 2a: Initialize valid output register
        end else begin
            if (valid_in) begin
                // Step 3: Check if valid_in is high, then accumulate data
                sum_reg <= sum_reg + data_in; // Step 3: Add data_in to sum_reg
                count <= count + 1; // Step 3: Increment count

                // Step 3d: Check if four data inputs have been accumulated
                if (count == 3) begin
                    valid_out_reg <= 1; // Step 3d: Set valid output to indicate completion
                    count <= 0; // Step 3d: Reset count after four inputs
                    sum_reg <= 0; // Step 3d: Reset sum after producing valid output
                end else begin
                    valid_out_reg <= 0; // Step 3d: Maintain valid output low if not completed
                end
            end
        end
    end

    // Step 4: Output assignments
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            data_out <= 0; // Initialize data_out to 0 on reset
        end else if (valid_out_reg) begin
            data_out <= sum_reg; // Assign sum register to data_out
        end
    end

    assign valid_out = valid_out_reg; // Assign valid_out_reg to valid_out

endmodule