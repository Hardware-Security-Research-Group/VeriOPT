// Step 1: Declare the module and its ports
module serial2parallel(
    input clk,
    input rst_n,
    input din_serial,
    input din_valid,
    output reg [7:0] dout_parallel, 
    output reg dout_valid
);

// Step 2: Define the internal signals and registers
reg [3:0] cnt; 
reg [7:0] shift_reg; 

// Step 3: Implement the counter logic
// Initialize the counter to 0 when the reset signal is low
// Increment the counter by 1 on every rising edge of the clock signal when the input data is valid
// Reset the counter to 0 when it reaches 8 (i.e., when 8 serial input data bits have been received)
always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin // Step 6: Implement the reset logic
        cnt <= 4'd0;
        shift_reg <= 8'd0;
        dout_valid <= 1'd0;
        dout_parallel <= 8'd0;
    end else begin
        if (din_valid) begin
            // Step 4: Implement the shift register logic
            // Shift the serial input data into the shift register
            shift_reg <= {din_serial, shift_reg[7:1]}; // shift from most significant bit to least significant bit
            // Increment the counter
            cnt <= cnt + 1'd1;
            // Update the output data when 8 bits have been received
            if (cnt == 4'd8) begin
                // Step 5: Implement the output validity logic
                // Set the output validity signal to 1 when the counter reaches 8
                dout_valid <= 1'd1;
                // Output the parallel data
                dout_parallel <= shift_reg;
                // Reset the counter
                cnt <= 4'd0;
            end else begin
                // Set the output validity signal to 0 when the counter is not equal to 8
                dout_valid <= 1'd0;
                // No change to dout_parallel
            end
        end else begin
            // Handle the case when the input data is not valid (din_valid is low)
            // Set the output validity signal to 0
            dout_valid <= 1'd0;
            // Fix: Reset cnt when din_valid is low
            // This ensures that cnt is reset when din_valid is low
            cnt <= 4'd0;
            // Fix: Do not change dout_parallel when din_valid is low
            // No assignment to dout_parallel is needed here, as it should remain unchanged
            // when din_valid is low
        end
    end
end

endmodule