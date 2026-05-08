// Step 1: Declare the module and parameters
module serial2parallel(
    input clk,
    input rst_n,
    input din_serial,
    input din_valid,
    output [7:0] dout_parallel,
    output dout_valid
);

// Step 2: Initialize registers and wires
reg [3:0] cnt; // 4-bit counter to keep track of the number of serial input data bits received
reg [7:0] dout_parallel_reg; // 8-bit register to store the parallel output data
reg dout_valid_reg; // 1-bit register to indicate the validity of the output data

// Step 3: Counter logic
always @(posedge clk or negedge rst_n) begin
    // Step 3a: If the reset signal is low, reset the counter to 0
    if (~rst_n) begin
        cnt <= 4'd0;
    end else if (din_valid) begin
        // Step 3b: Increment the counter by 1 if the input data is valid
        if (cnt == 4'd7) begin
            cnt <= 4'd0;
        end else begin
            cnt <= cnt + 1'd1;
        end
    end else begin
        // Fix: Reset the counter to 0 when din_valid is 0
        cnt <= 4'd0;
    end
end

// Step 4: Parallel output logic
always @(posedge clk or negedge rst_n) begin
    // Step 4a: If the reset signal is low, reset the parallel output data to 0
    if (~rst_n) begin
        dout_parallel_reg <= 8'd0;
    end else if (din_valid) begin
        // Step 4b: Shift the current value of dout_parallel one bit to the left and add the new input data bit din_serial to the least significant bit
        if (cnt == 4'd7) begin
            dout_parallel_reg <= {dout_parallel_reg[6:0], din_serial};
        end else begin
            dout_parallel_reg <= {dout_parallel_reg[6:0], din_serial};
        end
    end else begin
        // Fix: Reset the parallel output data to 0 when din_valid is 0
        dout_parallel_reg <= 8'd0;
    end
end

// Step 5: Validity signal logic
always @(posedge clk or negedge rst_n) begin
    // Step 5a: If the reset signal is low, reset the validity signal to 0
    if (~rst_n) begin
        dout_valid_reg <= 1'd0;
    end else if (~din_valid) begin
        // Fix: Reset the validity signal to 0 when din_valid is 0
        dout_valid_reg <= 1'd0;
    end else if (din_valid) begin
        // Step 5b: If the counter reaches 7, set the validity signal to 1
        if (cnt == 4'd7) begin
            dout_valid_reg <= 1'd1;
        end else if (dout_valid_reg == 1'd1) begin
            // Fix: Reset the validity signal to 0 after it is set to 1, if counter is not 7
            if (cnt != 4'd7) begin
                dout_valid_reg <= 1'd0;
            end
        end
    end
end

// Step 6: Output assignments
assign dout_parallel = dout_parallel_reg;
assign dout_valid = dout_valid_reg;

endmodule