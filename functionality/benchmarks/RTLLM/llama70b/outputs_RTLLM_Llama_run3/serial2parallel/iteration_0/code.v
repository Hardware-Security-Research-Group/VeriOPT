module serial2parallel(
    input clk,
    input rst_n,
    input din_serial,
    input din_valid,
    output reg [7:0] dout_parallel,
    output reg dout_valid
);

// Step 1: Internal Signals and Registers
reg [3:0] cnt; // 4-bit counter

// Step 2: Counter Logic
always @(posedge clk or negedge rst_n) begin
    // Step 3: Reset counter and outputs when rst_n is low
    if (~rst_n) begin
        cnt <= 4'd0;
        dout_parallel <= 8'd0;
        dout_valid <= 1'b0;
    end else if (din_valid) begin
        // Step 3: Increment counter
        if (cnt == 4'd7) begin
            cnt <= 4'd0; // Reset counter after reaching 7
        end else begin
            cnt <= cnt + 1'd1; // Increment counter
        end
        
        // Step 4: Construct parallel output
        if (cnt == 4'd0) begin
            // First bit, directly assign
            dout_parallel <= {7'd0, din_serial}; // MSB
        end else begin
            // Shift and add new bit
            dout_parallel <= {dout_parallel[6:0], din_serial}; // Shift and add new bit
        end
        
        // Step 5: Set output validity signal
        if (cnt == 4'd7) begin
            dout_valid <= 1'b1; // Set dout_valid to 1 after 8 bits
        end else begin
            dout_valid <= 1'b0; // Reset dout_valid otherwise
        end
    end
end

// No other logic is needed as everything is handled in the always block

endmodule