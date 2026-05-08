module accu (
    input clk,
    input rst_n,
    input [7:0] data_in,
    input valid_in,
    output valid_out,
    output [9:0] data_out
);

// Step 1: Define registers and wires
// Define registers to store the accumulated sum and the count of valid input data
reg [9:0] accum_sum; // Register to store the accumulated sum
reg [1:0] count; // Register to keep track of the number of valid input data
reg valid_out_reg; // Register to store the valid output signal

// Step 2: Initialize registers
// Initialize registers to zero
always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        // Initialize accum_sum, count, and valid_out_reg to zero when reset is low
        accum_sum <= 10'd0;
        count <= 2'd0;
        valid_out_reg <= 1'd0;
    end
end

// Step 3: Accumulate input data
// Accumulate input data when valid_in is high
always @(posedge clk) begin
    if (valid_in) begin
        // Check the current count value
        case (count)
            2'd0: begin
                // If count is 0, initialize accum_sum with data_in and increment count
                accum_sum <= data_in;
                count <= count + 1'd1;
                // Fix: Set valid_out_reg to 0 when count is not 3
                valid_out_reg <= 1'd0;
            end
            2'd1: begin
                // If count is 1, add data_in to accum_sum and increment count
                accum_sum <= accum_sum + data_in;
                count <= count + 1'd1;
                // Fix: Set valid_out_reg to 0 when count is not 3
                valid_out_reg <= 1'd0;
            end
            2'd2: begin
                // If count is 2, add data_in to accum_sum and increment count
                accum_sum <= accum_sum + data_in;
                count <= count + 1'd1;
                // Fix: Set valid_out_reg to 0 when count is not 3
                valid_out_reg <= 1'd0;
            end
            2'd3: begin
                // If count is 3, add data_in to accum_sum, reset count, and set valid_out_reg to 1
                accum_sum <= accum_sum + data_in;
                count <= 2'd0;
                valid_out_reg <= 1'd1;
            end
        endcase
    end else begin
        // Fix: Set valid_out_reg to 0 when valid_in is low
        valid_out_reg <= 1'd0;
        // Do nothing when valid_in is low
    end
end

// Step 4: Generate valid output signal
// Not needed as valid_out_reg is already assigned in the previous always block
// assign valid_out = valid_out_reg;

// Step 5: Assign output ports
// Assign output ports
assign valid_out = valid_out_reg;
assign data_out = accum_sum;

endmodule