// Step 1: Module Declaration
module serial2parallel(
    input clk,
    input rst_n,
    input din_serial,
    input din_valid,
    output [7:0] dout_parallel,
    output dout_valid
);

// Step 2: Register and Wire Declaration
reg [7:0] dout_parallel_reg; // Register to store the parallel output data
reg [3:0] cnt; // 4-bit counter to keep track of the number of serial input data bits received
reg dout_valid_reg; // Register to store the validity signal for the output data
wire dout_valid_wire; // Wire to assign the value of dout_valid_reg to the output port dout_valid

// Step 3: Counter Logic
// Implement a 4-bit counter (cnt) that increments by 1 on every rising edge of the clock signal (clk) when the input data is valid (din_valid == 1)
always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin // Reset the counter (cnt) to 0 when the reset signal (rst_n) is low
        cnt <= 4'd0;
    end else if (din_valid) begin // Increment the counter (cnt) by 1 when the input data is valid
        if (cnt == 4'd7) begin // If 8 serial input data bits have been received, reset the counter (cnt) to 0
            cnt <= 4'd0;
        end else begin
            cnt <= cnt + 1'd1; // Increment the counter (cnt) by 1
        end
    end
end

// Step 4: Parallel Output Data Generation
// Use the counter (cnt) to determine when 8 serial input data bits have been received
always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin // Reset the parallel output data (dout_parallel_reg) to 0 when the reset signal (rst_n) is low
        dout_parallel_reg <= 8'd0;
    end else if (din_valid) begin // Shift the serial input data (din_serial) into the parallel output data (dout_parallel_reg) from the most significant bit to the least significant bit
        if (cnt == 4'd7) begin // If 8 serial input data bits have been received, shift the serial input data (din_serial) into the most significant bit of the parallel output data (dout_parallel_reg)
            dout_parallel_reg <= {din_serial, dout_parallel_reg[7:1]};
        end else if (cnt == 4'd6) begin // If 7 serial input data bits have been received, shift the serial input data (din_serial) into the second most significant bit of the parallel output data (dout_parallel_reg)
            dout_parallel_reg <= {dout_parallel_reg[7], din_serial, dout_parallel_reg[6:1]};
        end else if (cnt == 4'd5) begin // If 6 serial input data bits have been received, shift the serial input data (din_serial) into the third most significant bit of the parallel output data (dout_parallel_reg)
            dout_parallel_reg <= {dout_parallel_reg[7:1], din_serial, dout_parallel_reg[5:1]};
        end else if (cnt == 4'd4) begin // If 5 serial input data bits have been received, shift the serial input data (din_serial) into the fourth most significant bit of the parallel output data (dout_parallel_reg)
            dout_parallel_reg <= {dout_parallel_reg[7:2], din_serial, dout_parallel_reg[4:1]};
        end else if (cnt == 4'd3) begin // If 4 serial input data bits have been received, shift the serial input data (din_serial) into the fifth most significant bit of the parallel output data (dout_parallel_reg)
            dout_parallel_reg <= {dout_parallel_reg[7:3], din_serial, dout_parallel_reg[3:1]};
        end else if (cnt == 4'd2) begin // If 3 serial input data bits have been received, shift the serial input data (din_serial) into the sixth most significant bit of the parallel output data (dout_parallel_reg)
            dout_parallel_reg <= {dout_parallel_reg[7:4], din_serial, dout_parallel_reg[2:1]};
        end else if (cnt == 4'd1) begin // If 2 serial input data bits have been received, shift the serial input data (din_serial) into the seventh most significant bit of the parallel output data (dout_parallel_reg)
            dout_parallel_reg <= {dout_parallel_reg[7:5], din_serial, dout_parallel_reg[1]};
        end else begin // If 1 serial input data bit has been received, shift the serial input data (din_serial) into the least significant bit of the parallel output data (dout_parallel_reg)
            dout_parallel_reg <= {dout_parallel_reg[7:6], din_serial};
        end
    end
end

// Step 5: Validity Signal Generation
// Set the validity signal (dout_valid_reg) to 1 when 8 serial input data bits have been received and the parallel output data is valid
always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin // Reset the validity signal (dout_valid_reg) to 0 when the reset signal (rst_n) is low
        dout_valid_reg <= 1'b0;
    end else if (cnt == 4'd7) begin // Set the validity signal (dout_valid_reg) to 1 when 8 serial input data bits have been received
        dout_valid_reg <= 1'b1;
    end else begin // Reset the validity signal (dout_valid_reg) to 0 when less than 8 serial input data bits have been received
        dout_valid_reg <= 1'b0;
    end
end

// Step 6: Output Assignment
// Assign the value of dout_parallel_reg to the output port dout_parallel
assign dout_parallel = dout_parallel_reg;
// Assign the value of dout_valid_reg to the output port dout_valid
assign dout_valid = dout_valid_reg;

endmodule