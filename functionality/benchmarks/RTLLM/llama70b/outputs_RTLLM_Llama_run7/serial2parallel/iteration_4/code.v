// Step 1: Declare the module and its ports
module serial2parallel(
    input clk,
    input rst_n,
    input din_serial,
    input din_valid,
    output reg [7:0] dout_parallel,
    output reg dout_valid
);

// Step 2: Declare the internal signals and variables
reg [3:0] cnt; // 4-bit counter
reg [7:0] shift_reg; // 8-bit shift register

// Step 3: Implement the counter logic
// On the rising edge of the clock signal (clk), increment the counter (cnt) when the input data is valid (din_valid)
// Reset the counter (cnt) when the reset signal (rst_n) is low
always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        // Step 5: Implement the output validity logic
        // When the reset signal (rst_n) is low, reset the dout_valid signal to 0
        cnt <= 4'd0;
        shift_reg <= 8'd0;
        dout_valid <= 1'b0;
        dout_parallel <= 8'd0;
    end else if (din_valid) begin
        // Implement the counter logic
        if (cnt < 4'd7) begin
            // Step 3: Increment the counter (cnt) when the input data is valid (din_valid)
            cnt <= cnt + 1'd1;
        end else begin
            // Step 3: Reset the counter (cnt) when 8 bits have been received
            cnt <= 4'd0;
        end

        // Step 4: Implement the parallel output logic
        // On the rising edge of the clock signal (clk), shift the serial input data (din_serial) into the parallel output register (dout_parallel) when the input data is valid (din_valid)
        shift_reg <= {din_serial, shift_reg[7:1]};

        // Step 4: Implement the output validity logic
        // When the counter (cnt) reaches 7 (indicating that 8 serial data bits have been received), set the dout_valid signal to 1
        if (cnt == 4'd7) begin
            // Step 5: Implement the output validity logic
            // When the counter (cnt) reaches 7, set the dout_valid signal to 1
            dout_valid <= 1'b1;
            // Step 6: Implement the output assignment
            // Assign the parallel output data (dout_parallel) to the output port
            dout_parallel <= shift_reg;
        end else if (dout_valid) begin
            // Fix: Reset dout_valid to 0 after one clock cycle
            // This ensures that dout_valid is only high for one clock cycle
            dout_valid <= 1'b0;
        end else begin
            // Fix: Always reset dout_valid to 0 when cnt is not 7
            // This ensures that dout_valid is not accidentally set to 1
            dout_valid <= 1'b0;
        end
    end else begin
        // Fix: If din_valid is 0, reset the counter and shift register
        // This ensures that the module is properly reset when din_valid is 0
        cnt <= 4'd0;
        shift_reg <= 8'd0;
        dout_valid <= 1'b0; // Fix: Reset dout_valid to 0 when din_valid is 0
    end
end

endmodule