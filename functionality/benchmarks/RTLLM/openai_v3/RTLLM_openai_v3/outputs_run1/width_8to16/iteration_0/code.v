module width_8to16 (
    input clk,
    input rst_n,
    input valid_in,
    input [7:0] data_in,
    output reg valid_out,
    output reg [15:0] data_out
);

    // Register to hold the first 8-bit data
    reg [7:0] data_lock; 

    // Flag to track if the first 8-bit data has been received
    reg flag;

    // Always block sensitive to clock and reset
    always @(posedge clk or negedge rst_n) begin
        // Step 2: Reset Logic
        if (!rst_n) begin
            // Clear data_out and valid_out on reset
            data_out <= 16'b0;
            valid_out <= 1'b0;
            // Reset data_lock and flag
            data_lock <= 8'b0;
            flag <= 1'b0;
        end else begin
            // Step 3: Data Locking and Concatenation Logic
            if (valid_in) begin
                if (!flag) begin
                    // First 8-bit data received, store in data_lock
                    data_lock <= data_in;
                    // Set flag to indicate first data is stored
                    flag <= 1'b1;
                end else begin
                    // Second 8-bit data received, concatenate with data_lock
                    data_out <= {data_lock, data_in};
                    // Set valid_out to indicate valid output data
                    valid_out <= 1'b1;
                    // Reset flag after data concatenation
                    flag <= 1'b0;
                end
            end else begin
                // Keep valid_out low when no valid input
                valid_out <= 1'b0;
            end
        end
    end

endmodule