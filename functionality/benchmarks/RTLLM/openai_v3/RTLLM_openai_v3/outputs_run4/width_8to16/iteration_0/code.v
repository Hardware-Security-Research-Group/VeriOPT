module width_8to16 (
    input wire clk,       // Clock signal
    input wire rst_n,     // Active-low reset signal
    input wire valid_in,  // Valid input signal
    input wire [7:0] data_in, // 8-bit input data
    output reg valid_out, // Valid output signal
    output reg [15:0] data_out // 16-bit output data
);

// Internal registers
reg [7:0] data_lock; // Register to store the first 8-bit data
reg flag;            // Flag to indicate the first data has been received

// Sequential logic block triggered by clock and reset
always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        // Reset logic: Clear outputs and flag
        data_out <= 16'd0; // Step 4: Reset data_out to 0
        valid_out <= 1'b0; // Step 4: Reset valid_out to 0
        flag <= 1'b0;      // Step 4: Reset flag to 0
    end else begin
        if (valid_in) begin
            if (!flag) begin
                // Step 5: First valid data received
                data_lock <= data_in; // Store first data in data_lock
                flag <= 1'b1;         // Set flag indicating data is locked
            end else begin
                // Step 5 and 6: Second valid data received, complete conversion
                data_out <= {data_lock, data_in}; // Concatenate data_lock and data_in
                valid_out <= 1'b1; // Indicate valid output
                flag <= 1'b0;      // Reset flag for next data pair
            end
        end else begin
            valid_out <= 1'b0; // Ensure valid_out is low when output is not valid
        end
    end
end

endmodule