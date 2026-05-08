// Module serial2parallel: This module converts a serial input to a parallel output
module serial2parallel(
    input clk,
    input rst_n,
    input din_serial,
    input din_valid,
    output [7:0] dout_parallel,
    output dout_valid
);

// Declare registers and wires
reg [3:0] cnt; // Counter to keep track of the number of serial input data bits received
reg [7:0] dout_parallel_reg; // Register to store the parallel output data
reg dout_valid_reg; // Register to store the validity signal for the output data

// Step 3: Implement the Counter Logic
// Implement a counter logic using the cnt register to keep track of the number of serial input data bits received
always @(posedge clk or negedge rst_n) begin
    // Reset the counter to 0 when rst_n is 0
    if (!rst_n) begin
        cnt <= 4'd0;
        // Step 5: Implement the Validity Signal Logic
        // Reset the validity signal to 0 when rst_n is 0
        dout_valid_reg <= 1'b0;
        // Step 4: Implement the Parallel Output Logic
        // Reset the parallel output data to 0 when rst_n is 0
        dout_parallel_reg <= 8'd0;
    end else if (din_valid) begin
        // Increment the counter by 1 on every rising edge of the clock signal clk when din_valid is 1
        if (cnt == 4'd7) begin
            cnt <= 4'd0;
            // Step 5: Implement the Validity Signal Logic
            // Set the validity signal to 1 when all 8 serial data bits have been received
            // Fix: Set dout_valid_reg to 1 only when cnt is 7
            dout_valid_reg <= 1'b1;
            // Step 4: Implement the Parallel Output Logic
            // Shift the bits of dout_parallel to the left on every rising edge of the clock signal clk when din_valid is 1
            // The least significant bit of dout_parallel should be assigned the value of din_serial on every rising edge of the clock signal clk when din_valid is 1
            dout_parallel_reg <= {din_serial, dout_parallel_reg[7:1]};
        end else begin
            cnt <= cnt + 1;
            // Step 4: Implement the Parallel Output Logic
            // Shift the bits of dout_parallel to the left on every rising edge of the clock signal clk when din_valid is 1
            // The least significant bit of dout_parallel should be assigned the value of din_serial on every rising edge of the clock signal clk when din_valid is 1
            dout_parallel_reg <= {din_serial, dout_parallel_reg[7:1]};
            // Step 5: Implement the Validity Signal Logic
            // Set the validity signal to 0 when the counter is not equal to 8
            dout_valid_reg <= 1'b0;
        end
    end else begin
        // Fix: If din_valid is 0, reset the counter and the validity signal to 0
        // Also reset the parallel output data to 0
        cnt <= 4'd0;
        dout_valid_reg <= 1'b0;
        dout_parallel_reg <= 8'd0;
    end
end

// Additional logic to reset dout_valid when din_valid is 0 or cnt is not 0
always @(posedge clk) begin
    if (!din_valid || cnt != 4'd0) begin
        // Fix: Reset dout_valid to 0 when din_valid is 0 or cnt is not 0
        dout_valid_reg <= 1'b0;
    end
end

// Step 6: Implement the Output Logic
// Assign the values of dout_parallel and dout_valid to the output ports
assign dout_parallel = dout_parallel_reg;
assign dout_valid = dout_valid_reg;

endmodule