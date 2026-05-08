// Module Declaration
module width_8to16 (
    input clk,
    input rst_n,
    input valid_in,
    input [7:0] data_in,
    output reg valid_out,
    output reg [15:0] data_out
);

// Internal Signal Declaration
reg [7:0] data_lock; // Step 2: Declare internal signal to store the first valid data
reg flag; // Step 2: Declare internal signal to indicate whether the first valid data has been stored

// Data Lock Logic
always @(posedge clk or negedge rst_n) begin
    // Step 3: Implement data lock logic to store the first valid data in data_lock and set the flag signal
    if (!rst_n) begin
        // Step 6: Reset data_lock and flag
        data_lock <= 8'd0;
        flag <= 1'd0;
        valid_out <= 1'd0; // Reset valid_out
    end else if (valid_in && !flag) begin
        // Step 3a: Store first valid data in data_lock and set flag
        data_lock <= data_in;
        flag <= 1'd1;
    end else if (valid_in && flag) begin
        // Step 5: Update valid_out signal to high when valid_in is high and flag is high
        valid_out <= 1'd1;
    end else begin
        // Step 5: Reset valid_out signal to low
        valid_out <= 1'd0;
    end
end

// Data Out Logic
always @(posedge clk or negedge rst_n) begin
    // Step 4: Implement data out logic to update the data_out register
    if (!rst_n) begin
        // Step 6: Reset data_out
        data_out <= 16'd0;
    end else if (valid_in && flag) begin
        // Step 4a: Concatenate data_lock and data_in to form 16-bit output
        data_out <= {data_lock, data_in};
        // Reset flag after data_out is updated
        flag <= 1'd0;
    end
end

endmodule