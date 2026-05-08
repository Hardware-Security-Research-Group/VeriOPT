module freq_div(
    input CLK_in,
    input RST,
    output reg CLK_50,
    output reg CLK_10,
    output reg CLK_1
);

// Declare counters for 10MHz and 1MHz clock signals
reg [5:0] cnt_10; // Counter for 10MHz clock signal
reg [7:0] cnt_100; // Counter for 1MHz clock signal

// Implement the logic for the counters and output signals
always @(posedge CLK_in or negedge RST) begin
    // Fix: Correct the reset condition
    if (~RST) begin // Reset condition
        // Reset the counters and output signals
        CLK_50 <= 1'b0; // Reset CLK_50 to 0
        CLK_10 <= 1'b0; // Reset CLK_10 to 0
        CLK_1 <= 1'b0; // Reset CLK_1 to 0
        cnt_10 <= 6'd0; // Reset counter cnt_10 to 0
        cnt_100 <= 8'd0; // Reset counter cnt_100 to 0
    end else begin // Normal operation
        // Step 3: Generate the 50MHz clock signal (CLK_50)
        // Toggle CLK_50 on every positive edge of CLK_in
        CLK_50 <= ~CLK_50; // Toggle CLK_50

        // Step 4: Generate the 10MHz clock signal (CLK_10)
        // Fix: Correct the counter check for CLK_10
        if (CLK_10) begin
            // Check if counter cnt_10 reaches 9
            if (cnt_10 == 6'd9) begin 
                // Toggle CLK_10 and reset the counter
                CLK_10 <= 1'b0; // Toggle CLK_10
                cnt_10 <= 6'd0; // Reset counter cnt_10 to 0
            end else begin
                // Increment the counter
                cnt_10 <= cnt_10 + 1'b1; // Increment counter cnt_10
            end
        end else begin
            // Check if counter cnt_10 reaches 0
            if (cnt_10 == 6'd0) begin 
                // Toggle CLK_10 and reset the counter
                CLK_10 <= 1'b1; // Toggle CLK_10
                cnt_10 <= 6'd1; // Reset counter cnt_10 to 1
            end else begin
                // Increment the counter
                cnt_10 <= cnt_10 + 1'b1; // Increment counter cnt_10
            end
        end

        // Step 5: Generate the 1MHz clock signal (CLK_1)
        // Fix: Correct the counter check for CLK_1
        if (CLK_1) begin
            // Check if counter cnt_100 reaches 99
            if (cnt_100 == 8'd99) begin 
                // Toggle CLK_1 and reset the counter
                CLK_1 <= 1'b0; // Toggle CLK_1
                cnt_100 <= 8'd0; // Reset counter cnt_100 to 0
            end else begin
                // Increment the counter
                cnt_100 <= cnt_100 + 1'b1; // Increment counter cnt_100
            end
        end else begin
            // Check if counter cnt_100 reaches 0
            if (cnt_100 == 8'd0) begin 
                // Toggle CLK_1 and reset the counter
                CLK_1 <= 1'b1; // Toggle CLK_1
                cnt_100 <= 8'd1; // Reset counter cnt_100 to 1
            end else begin
                // Increment the counter
                cnt_100 <= cnt_100 + 1'b1; // Increment counter cnt_100
            end
        end
    end
end

endmodule