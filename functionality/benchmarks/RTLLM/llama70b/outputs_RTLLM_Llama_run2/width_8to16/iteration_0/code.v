module width_8to16(
    input clk,
    input rst_n,
    input valid_in,
    input [7:0] data_in,
    output reg valid_out,
    output reg [15:0] data_out
);

// Step 2: Define internal registers and signals
reg [7:0] data_lock; // Register to store the first valid 8-bit data
reg flag; // Flag signal to track whether the first valid data has been stored

// Step 3: Implement the data storage logic
always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        // Step 6: Reset logic
        data_lock <= 8'd0;
        flag <= 1'b0;
        valid_out <= 1'b0;
        data_out <= 16'd0;
    end else begin
        // Step 3: Implement the data storage logic
        if (valid_in && !flag) begin
            // Store the input data in the data_lock register and set the flag signal to active
            data_lock <= data_in;
            flag <= 1'b1;
        end

        // Step 4: Implement the data conversion logic
        if (valid_in && flag) begin
            // Concatenate the contents of the data_lock register and the input data_in register to form a 16-bit output
            data_out <= {data_lock, data_in};
            valid_out <= 1'b1; // Set the valid_out signal to active
            flag <= 1'b0; // Reset the flag signal
        end else if (!valid_in && flag) begin
            // Do nothing, wait for the next valid input
        end else begin
            // Step 5: Implement the output valid signal logic
            valid_out <= 1'b0; // Set the valid_out signal to inactive
        end
    end
end

endmodule