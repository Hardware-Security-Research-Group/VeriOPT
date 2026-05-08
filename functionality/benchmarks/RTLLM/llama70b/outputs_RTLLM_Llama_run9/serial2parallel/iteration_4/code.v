// Module Declaration (Step 1)
module serial2parallel(
    input clk,
    input rst_n,
    input din_serial,
    input din_valid,
    output reg [7:0] dout_parallel,
    output reg dout_valid
);

// Counter Declaration (Step 2)
reg [3:0] cnt; // 4-bit counter to keep track of the number of serial input data bits received
reg [7:0] shift_reg; // 8-bit shift register to store the serial input data

// Reset Logic (Step 3)
always @(posedge clk or negedge rst_n) begin
    // Reset counter and output signals when reset signal is low
    if (!rst_n) begin
        // Step 3: Reset counter and output signals
        cnt <= 4'd0;
        shift_reg <= 8'd0;
        dout_parallel <= 8'd0;
        dout_valid <= 1'd0;
    end else begin
        // Counter Increment (Step 4)
        if (din_valid) begin
            // Increment counter by 1 on every rising edge of the clock signal
            cnt <= cnt + 1'd1;
            
            // Data Shift (Step 5)
            // Shift serial input data into shift register
            shift_reg <= {din_serial, shift_reg[7:1]};
            
            // Output Validity (Step 6)
            // Set output validity signal to 1 when all 8 serial data bits have been received
            if (cnt == 4'd8) begin
                // Step 7: Output Data
                // Output the 8-bit parallel data
                dout_parallel <= shift_reg;
                dout_valid <= 1'd1;
                
                // Counter Reset (Step 8)
                // Reset counter to 0 when all 8 serial data bits have been received
                cnt <= 4'd0;
            end else begin
                // Fix: Reset dout_valid to 0 when not all 8 bits are received
                // Explicit comment: Reset dout_valid to 0 when not all 8 bits are received
                dout_valid <= 1'd0;
            end
        end else begin
            // Fix: Reset dout_valid to 0 when din_valid is 0
            // Explicit comment: Reset dout_valid to 0 when din_valid is 0
            // Also reset cnt and shift_reg
            // Explicit comment: Reset cnt and shift_reg to 0 when din_valid is 0
            dout_valid <= 1'd0;
            // Fix: Reset counter to 0 when din_valid is 0
            // Explicit comment: Reset counter to 0 when din_valid is 0
            cnt <= 4'd0;
            // Fix: Reset shift register to 0 when din_valid is 0
            // Explicit comment: Reset shift register to 0 when din_valid is 0
            shift_reg <= 8'd0;
        end
    end
end

endmodule