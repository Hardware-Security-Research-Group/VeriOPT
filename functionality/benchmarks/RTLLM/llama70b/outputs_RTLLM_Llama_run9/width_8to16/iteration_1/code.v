module width_8to16 (
    input clk,
    input rst_n,
    input valid_in,
    input [7:0] data_in,
    output valid_out,
    output [15:0] data_out
);

// Step 1: Declare internal registers and wires
reg [7:0] data_lock; // Register to store the first 8-bit valid data
reg [15:0] data_out_reg; // Register to store the 16-bit output data
reg flag; // Flag to track the arrival of the first valid data
reg valid_out_reg; // Register to track the validity of the output data // Fix: Added a separate register to track the validity of the output data

// Step 2: Implement the data_out register logic
// Step 3: Implement the data_lock register logic
// Step 4: Implement the flag logic
always @(posedge clk or negedge rst_n) begin
    // Step 1: Reset condition
    if (!rst_n) begin
        // Reset all registers to 0
        data_out_reg <= 16'd0;
        data_lock <= 8'd0;
        flag <= 1'd0;
        valid_out_reg <= 1'd0; // Fix: Reset valid_out_reg to 0 on reset
    end else begin
        // Step 2: Update data_out register
        if (valid_in && !flag) begin
            // Store the first 8-bit valid data in data_lock
            data_lock <= data_in;
            // Set flag to 1 to indicate arrival of first valid data
            flag <= 1'd1;
        end else if (valid_in && flag) begin
            // Concatenate data_lock and data_in to form 16-bit output
            data_out_reg <= {data_lock, data_in};
            // Set valid_out_reg to 1 to indicate valid output data // Fix: Set valid_out_reg to 1 when data_out_reg is updated
            valid_out_reg <= 1'd1;
            // Reset flag to 0 after updating data_out_reg
            flag <= 1'd0; 
        end else if (valid_out_reg) begin
            // Reset valid_out_reg to 0 after one clock cycle // Fix: Reset valid_out_reg to 0 after one clock cycle
            valid_out_reg <= 1'd0;
        end
    end
end

// Step 5: Implement the valid_out and data_out logic
assign valid_out = valid_out_reg; // Fix: Assign valid_out to valid_out_reg // Assign valid_out to the contents of valid_out_reg
assign data_out = data_out_reg; // Assign data_out to the contents of data_out_reg

endmodule