module width_8to16 (
    input clk,              // Clock signal
    input rst_n,            // Active-low reset signal
    input valid_in,         // Input validity signal
    input [7:0] data_in,    // 8-bit input data
    output reg valid_out,   // Output validity signal
    output reg [15:0] data_out  // 16-bit output data
);

reg [7:0] data_lock;  // Register to store the first 8-bit data
reg flag;             // Flag to track reception of the first data

always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        // Implementation Step 5: Reset Logic
        // Reset data_lock, data_out, valid_out, and flag on reset
        data_lock <= 8'b0;
        data_out <= 16'b0;
        valid_out <= 1'b0;
        flag <= 1'b0;
    end else begin
        // Implementation Step 3: Data Locking
        if (valid_in) begin
            if (!flag) begin
                // Store the first 8-bit data and set flag
                data_lock <= data_in;
                flag <= 1'b1;
                valid_out <= 1'b0; // Invalidate output until second data arrives
            end else begin
                // Implementation Step 4: Data Concatenation and Output Generation
                // Concatenate data_lock and data_in to form 16-bit data_out
                data_out <= {data_lock, data_in};
                valid_out <= 1'b1; // Set valid_out high to indicate valid output
                flag <= 1'b0; // Reset flag for the next operation
            end
        end else begin
            valid_out <= 1'b0; // Ensure output is invalid when input is not valid
        end
    end
end

endmodule