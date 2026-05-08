module accu (
    input clk,
    input rst_n,
    input [7:0] data_in,
    input valid_in,
    output reg valid_out,
    output reg [9:0] data_out
);

    // Registers for accumulation and counting
    reg [9:0] accumulator; // Step 1: Declare a 10-bit accumulator register
    reg [1:0] data_count;  // Step 1: Declare a 2-bit counter for input count

    // Always block for sequential logic
    always @(posedge clk or negedge rst_n) begin
        // Step 2: Reset Logic
        if (!rst_n) begin
            accumulator <= 10'd0; // Reset accumulator to 0
            data_count <= 2'd0;   // Reset data count to 0
            valid_out <= 1'b0;    // Reset valid_out to 0
        end 
        // Step 3: Accumulation Logic
        else if (valid_in) begin
            accumulator <= accumulator + data_in; // Add input data to accumulator
            data_count <= data_count + 1;         // Increment data count

            // Step 4: Output Logic
            if (data_count == 3) begin
                data_out <= accumulator + data_in; // Output accumulated result
                valid_out <= 1'b1;                 // Set valid_out to 1
                accumulator <= 10'd0;              // Reset accumulator for next cycle
                data_count <= 2'd0;                // Reset data count for next cycle
            end else begin
                valid_out <= 1'b0; // Maintain valid_out as 0 if not yet 4 inputs
            end
        end
    end

endmodule