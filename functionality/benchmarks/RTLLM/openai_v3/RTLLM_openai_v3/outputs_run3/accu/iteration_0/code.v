module accu (
    input clk,                  // Clock input for synchronization
    input rst_n,                // Active-low reset signal
    input [7:0] data_in,        // 8-bit input data for addition
    input valid_in,             // Input signal indicating readiness for new data
    output reg valid_out,       // Output signal indicating when 4 input data accumulation is reached
    output reg [9:0] data_out   // 10-bit output data representing the accumulated sum
);

    // Step 2: Declare Internal Registers
    reg [9:0] sum_reg;          // Register to store the accumulated sum
    reg [1:0] count;            // Register to keep track of the number of valid inputs received

    // Step 3: Reset Logic and Data Accumulation
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            // Reset all registers to 0
            sum_reg <= 10'd0;
            count <= 2'd0;
            valid_out <= 1'b0;
            data_out <= 10'd0;
        end else begin
            if (valid_in) begin
                // Step 4: Data Accumulation Logic
                sum_reg <= sum_reg + data_in;
                count <= count + 1;

                // Step 5: Check for Accumulation Completion
                if (count == 2'd3) begin
                    data_out <= sum_reg + data_in; // Output the accumulated sum
                    valid_out <= 1'b1; // Set valid_out to 1 for one clock cycle
                    sum_reg <= 10'd0; // Reset sum_reg for the next accumulation
                    count <= 2'd0; // Reset count for the next accumulation
                end else begin
                    valid_out <= 1'b0; // Ensure valid_out is 0 when not outputting the result
                end
            end else begin
                valid_out <= 1'b0; // Ensure valid_out is 0 when valid_in is not active
            end
        end
    end

endmodule