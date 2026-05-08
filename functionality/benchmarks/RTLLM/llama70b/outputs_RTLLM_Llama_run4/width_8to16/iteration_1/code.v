module width_8to16 (
    input clk,
    input rst_n,
    input valid_in,
    input [7:0] data_in,
    output reg valid_out,
    output reg [15:0] data_out
);

// Step 1: Declare internal registers and wires
reg [7:0] data_lock; // Register to store the first valid data
reg flag; // Flag to indicate whether the first valid data has been stored
reg [15:0] temp_data; // Wire to store the concatenated data

// Step 2: Implement the reset logic
// On reset, clear the internal registers
always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        // Step 3: Reset the data_out register to 0
        data_out <= 16'd0;
        // Step 3: Reset the data_lock register to 0
        data_lock <= 8'd0;
        // Step 3: Reset the flag register to 0
        flag <= 1'b0;
        // Step 3: Reset the valid_out signal to 0
        valid_out <= 1'b0;
    end else begin
        // Step 4: Implement the data locking mechanism
        // If valid_in is 1 and flag is 0, store the data_in in the data_lock register
        if (valid_in && !flag) begin
            // Fix: Store the data_in in the data_lock register
            data_lock <= data_in;
            // Set the flag register to 1 to indicate that the first valid data has been stored
            flag <= 1'b1;
            // Reset the valid_out signal to 0
            valid_out <= 1'b0;
        end else if (valid_in && flag) begin
            // Step 5: Implement the data concatenation and output generation
            // Concatenate the data_lock register and the data_in register to form a 16-bit output
            temp_data <= {data_lock, data_in};
            // Set the data_out register to the concatenated data
            data_out <= temp_data;
            // Set the valid_out signal to 1 to indicate the validity of the output data
            valid_out <= 1'b1;
            // Reset the flag register to 0
            flag <= 1'b0;
        end else if (!valid_in && flag) begin
            // Fix: Reset the valid_out signal to 0 when valid_in is 0
            valid_out <= 1'b0;
        end else begin
            // Fix: Keep the valid_out signal at 0 when neither of the above conditions are met
            valid_out <= 1'b0;
        end
    end
end

endmodule