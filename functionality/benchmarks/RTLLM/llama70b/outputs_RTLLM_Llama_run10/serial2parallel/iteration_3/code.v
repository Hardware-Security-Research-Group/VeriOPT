module serial2parallel(
    input clk,
    input rst_n,
    input din_serial,
    input din_valid,
    output [7:0] dout_parallel,
    output dout_valid
);

// Register and Wire Declaration
reg [7:0] shift_reg; // Register to store the parallel output data
reg [3:0] cnt; // 4-bit counter to keep track of the number of serial input data bits received
reg dout_valid_reg; // Register to store the validity signal for the output data

// Counter Logic
always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin // Reset the counter (cnt) to 0 when the reset signal (rst_n) is low
        // Fix: Reset the counter (cnt) to 0 when the reset signal (rst_n) is low
        cnt <= 4'd0;
        dout_valid_reg <= 1'b0; // Reset the validity signal (dout_valid_reg) to 0 when the reset signal (rst_n) is low
    end else if (din_valid) begin // Increment the counter (cnt) by 1 when the input data is valid
        if (cnt == 4'd7) begin // If 8 serial input data bits have been received, reset the counter (cnt) to 0
            cnt <= 4'd0;
            dout_valid_reg <= 1'b1; // Set the validity signal (dout_valid_reg) to 1 when 8 serial input data bits have been received
        end else begin
            cnt <= cnt + 1'd1; // Increment the counter (cnt) by 1
            dout_valid_reg <= 1'b0; // Reset the validity signal (dout_valid_reg) to 0 when less than 8 serial input data bits have been received
        end
    end else begin // Reset the counter (cnt) when the input data is not valid
        // Fix: Reset the counter (cnt) to 0 when the input data is not valid
        cnt <= 4'd0;
        if (dout_valid_reg == 1'b1) begin // Reset the validity signal (dout_valid_reg) to 0 when it is already 1 and din_valid is 0
            // Fix: Reset the validity signal (dout_valid_reg) to 0 after it is set to 1
            dout_valid_reg <= 1'b0;
        end
    end
end

// Parallel Output Data Generation
always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin // Reset the shift register (shift_reg) to 0 when the reset signal (rst_n) is low
        // Fix: Reset the shift register (shift_reg) to 0 when the reset signal (rst_n) is low
        shift_reg <= 8'd0;
    end else if (din_valid) begin // Shift the serial input data (din_serial) into the shift register (shift_reg)
        // Fix: Shift the serial input data (din_serial) into the shift register (shift_reg)
        shift_reg <= {din_serial, shift_reg[7:1]};
    end else begin // Preserve the shift register (shift_reg) when the input data is not valid
        shift_reg <= shift_reg;
    end
end

// Output Assignment
assign dout_parallel = shift_reg; // Assign the value of shift_reg to the output port dout_parallel
assign dout_valid = dout_valid_reg; // Assign the value of dout_valid_reg to the output port dout_valid

// Fix: Reset the dout_valid_reg signal to 0 after it is set to 1
always @(posedge clk) begin
    if (dout_valid_reg == 1'b1 && din_valid == 1'b0) begin
        // Fix: Reset the dout_valid_reg signal to 0 after it is set to 1
        dout_valid_reg <= 1'b0;
    end
end

endmodule