module width_8to16 (
    input clk,               // Clock signal
    input rst_n,             // Active-low reset signal
    input valid_in,          // Input signal indicating validity of input data
    input [7:0] data_in,     // 8-bit input data to be converted
    output reg valid_out,    // Output signal indicating validity of output data
    output reg [15:0] data_out // 16-bit output data resulting from width conversion
);

    // Step 2: Declare internal registers
    reg [7:0] data_lock;     // Register to store the first 8-bit input data
    reg flag;                // Register to indicate if the first data is stored

    // Step 3: Always block for synchronous logic
    always @(posedge clk or negedge rst_n) begin
        // Step 3: Reset logic
        if (!rst_n) begin
            data_lock <= 8'b0;  // Clear data_lock on reset
            flag <= 1'b0;       // Clear flag on reset
            data_out <= 16'b0;  // Clear data_out on reset
            valid_out <= 1'b0;  // Clear valid_out on reset
        end else begin
            // Step 4: Data handling logic
            if (valid_in) begin
                if (!flag) begin
                    // First data is valid and flag is not set
                    data_lock <= data_in; // Store first 8-bit data
                    flag <= 1'b1;         // Set flag to indicate first data is stored
                    valid_out <= 1'b0;    // Output is not valid yet
                end else begin
                    // Second data is valid and flag is set
                    data_out <= {data_lock, data_in}; // Concatenate data_lock and current data_in
                    valid_out <= 1'b1;  // Set valid_out to indicate output data is valid
                    flag <= 1'b0;       // Reset flag for next pair of inputs
                end
            end else begin
                valid_out <= 1'b0; // When valid_in is not asserted, ensure valid_out is low
            end
        end
    end

endmodule