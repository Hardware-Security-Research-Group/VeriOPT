module serial2parallel(
    input clk,
    input rst_n,
    input din_serial,
    input din_valid,
    output [7:0] dout_parallel,
    output dout_valid
);

// Register and Wire Declaration
reg [7:0] shift_reg; 
reg [3:0] cnt; 
reg dout_valid_reg; 

// Counter Logic
always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin 
        // Reset the counter (cnt) to 0 when the reset signal (rst_n) is low
        cnt <= 4'd0;
        dout_valid_reg <= 1'b0; 
    end else if (din_valid) begin 
        if (cnt == 4'd7) begin 
            // Reset the counter (cnt) to 0 when 8 serial input data bits have been received
            cnt <= 4'd0;
            // Set the validity signal (dout_valid_reg) to 1 when 8 serial input data bits have been received
            dout_valid_reg <= 1'b1; 
        end else begin
            // Increment the counter (cnt) by 1
            cnt <= cnt + 1'd1; 
            // Reset the validity signal (dout_valid_reg) to 0 when less than 8 serial input data bits have been received
            dout_valid_reg <= 1'b0; 
        end
    end else begin 
        // Reset the counter (cnt) to 0 when the input data is not valid
        cnt <= 4'd0; 
        // Reset the validity signal (dout_valid_reg) to 0 when it is already 1 and din_valid is 0
        if (dout_valid_reg == 1'b1) begin 
            // Reset the validity signal (dout_valid_reg) to 0 after it is set to 1
            dout_valid_reg <= 1'b0; 
        end
    end
end

// Parallel Output Data Generation
always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin 
        // Reset the shift register (shift_reg) to 0 when the reset signal (rst_n) is low
        shift_reg <= 8'd0;
    end else if (din_valid) begin 
        // Shift the serial input data (din_serial) into the shift register (shift_reg)
        shift_reg <= {din_serial, shift_reg[7:1]};
    end else begin 
        // Preserve the shift register (shift_reg) when the input data is not valid
        shift_reg <= shift_reg;
    end
end

// Output Assignment
assign dout_parallel = shift_reg; 
assign dout_valid = dout_valid_reg; 

// Reset the dout_valid_reg signal to 0 after it is set to 1
always @(posedge clk) begin
    if (dout_valid_reg == 1'b1 && din_valid == 1'b0) begin
        // Reset the dout_valid_reg signal to 0 after it is set to 1
        dout_valid_reg <= 1'b0; 
    end
    if (dout_valid_reg == 1'b1 && cnt == 4'd0 && din_valid == 1'b1) begin
        // Reset the dout_valid_reg signal to 0 after it is set to 1
        dout_valid_reg <= 1'b0; 
    end
end

// Additional Fix: Reset dout_valid_reg when din_valid is low
always @(posedge clk) begin
    if (din_valid == 1'b0) begin
        // Reset dout_valid_reg when din_valid is low
        dout_valid_reg <= 1'b0;
    end
    if (dout_valid_reg == 1'b1) begin
        // Reset dout_valid_reg after one clock cycle
        dout_valid_reg <= 1'b0;
    end
end

endmodule