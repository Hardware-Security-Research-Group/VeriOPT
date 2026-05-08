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

// Reset Logic (Step 3)
always @(posedge clk or negedge rst_n) begin
    // Reset counter and output signals when reset signal is low
    if (!rst_n) begin
        // Step 3: Reset counter and output signals
        cnt <= 4'd0;
        dout_parallel <= 8'd0;
        dout_valid <= 1'd0;
    end else begin
        // Counter Increment (Step 4)
        if (din_valid) begin
            // Increment counter by 1 on every rising edge of the clock signal
            cnt <= cnt + 1'd1;
            
            // Data Shift (Step 5)
            // Shift serial input data into parallel output data
            if (cnt == 4'd1) begin
                dout_parallel[7] <= din_serial;
            end else if (cnt == 4'd2) begin
                dout_parallel[6] <= din_serial;
            end else if (cnt == 4'd3) begin
                dout_parallel[5] <= din_serial;
            end else if (cnt == 4'd4) begin
                dout_parallel[4] <= din_serial;
            end else if (cnt == 4'd5) begin
                dout_parallel[3] <= din_serial;
            end else if (cnt == 4'd6) begin
                dout_parallel[2] <= din_serial;
            end else if (cnt == 4'd7) begin
                dout_parallel[1] <= din_serial;
            end else if (cnt == 4'd8) begin
                dout_parallel[0] <= din_serial;
                
                // Output Validity (Step 6)
                // Set output validity signal to 1 when all 8 serial data bits have been received
                dout_valid <= 1'd1;
                
                // Counter Reset (Step 8)
                // Reset counter to 0 when all 8 serial data bits have been received
                cnt <= 4'd0;
            end
        end else begin
            // Output Validity (Step 6)
            // Set output validity signal to 0 when not all 8 serial data bits have been received
            dout_valid <= 1'd0;
        end
    end
end

endmodule