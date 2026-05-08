module accu (
    input clk,                      // Clock input for synchronization
    input rst_n,                    // Active-low reset signal
    input [7:0] data_in,            // 8-bit input data for addition
    input valid_in,                 // Input signal indicating readiness for new data

    output reg valid_out,           // Output signal indicating when 4 input data accumulation is reached
    output reg [9:0] data_out       // 10-bit output data representing the accumulated sum
);

    // Register Declaration
    reg [9:0] accumulator;          // 10-bit register to store accumulated sum
    reg [1:0] count;                // 2-bit register to count the number of valid inputs

    // Step 3: Reset Logic
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            // Reset all registers to 0
            accumulator <= 10'd0;
            count <= 2'd0;
            valid_out <= 1'b0;
            data_out <= 10'd0;
        end else begin
            // Step 4: Accumulation and Counting Logic
            if (valid_in) begin
                // Accumulate data if valid_in is high
                accumulator <= accumulator + data_in;
                count <= count + 1'b1;
            end

            // Check if 4 inputs have been accumulated
            if (count == 2'd3) begin
                // Step 5: Valid Output Logic
                valid_out <= 1'b1;          // Set valid_out to 1
                data_out <= accumulator + data_in;   // Output the accumulated sum
                accumulator <= 10'd0;       // Reset accumulator
                count <= 2'd0;              // Reset count
            end else begin
                valid_out <= 1'b0;          // Ensure valid_out is 0 otherwise
            end
        end
    end

endmodule