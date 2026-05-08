module serial2parallel(
    input clk,
    input rst_n,
    input din_serial,
    input din_valid,
    output reg [7:0] dout_parallel,
    output reg dout_valid
);

// Step 1: Module Declaration
// Declare the module serial2parallel with input and output ports as specified in the problem statement

// Step 2: Counter Declaration
// Declare a 4-bit counter cnt to keep track of the number of serial input data bits received
reg [3:0] cnt;

// Step 3: Reset Logic
// Implement reset logic to reset the counter and output signals when the reset signal rst_n is low
always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        // Step 3a: Reset the counter cnt to 0
        cnt <= 4'd0;
        // Step 3b: Reset the output register dout_parallel to 0
        dout_parallel <= 8'd0;
        // Step 3c: Reset the output validity signal dout_valid to 0
        dout_valid <= 1'd0;
    end else if (din_valid) begin
        // Step 4: Counter Increment
        // Increment the counter cnt on the rising edge of the clock signal clk
        cnt <= cnt + 1'd1;
        // Step 5: Parallel Output Generation
        // Generate the parallel output dout_parallel by shifting the serial input data din_serial into the output register
        dout_parallel <= {dout_parallel[6:0], din_serial};
        // Step 6: Output Validity Signal
        // Set the output validity signal dout_valid to 1 when the counter cnt reaches 7
        if (cnt == 4'd7) begin
            // Step 6a: Set the output validity signal dout_valid to 1
            dout_valid <= 1'd1;
        end else begin
            // Step 6b: Reset the output validity signal dout_valid to 0
            dout_valid <= 1'd0;
        end
    end else begin
        // Step 7: Reset Counter and Output Signals
        // Reset the counter cnt and output signals when din_valid is 0
        cnt <= 4'd0;
        // Step 7a: Reset the output register dout_parallel to 0
        dout_parallel <= 8'd0;
        // Step 7b: Reset the output validity signal dout_valid to 0 after one clock cycle
        if (dout_valid == 1'd1) begin
            // Wait for one clock cycle before resetting dout_valid
            dout_valid <= 1'd1;
        end else begin
            // Fix: Reset dout_valid to 0 when din_valid is 0
            dout_valid <= 1'd0;
        end
    end
end

endmodule