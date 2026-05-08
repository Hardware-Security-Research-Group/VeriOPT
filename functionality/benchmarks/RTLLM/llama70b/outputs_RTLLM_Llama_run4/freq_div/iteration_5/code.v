module freq_div(
    input CLK_in,
    input RST,
    output reg CLK_50,
    output reg CLK_10,
    output reg CLK_1
);

// Declare counters for 50MHz, 10MHz and 1MHz clock signals
reg [1:0] cnt_50; // Counter for 50MHz clock signal
reg [5:0] cnt_10; // Counter for 10MHz clock signal
reg [7:0] cnt_100; // Counter for 1MHz clock signal

// Implement the logic for the counters and output signals
always @(posedge CLK_in or negedge RST) begin
    // Fix: Correct the reset condition
    if (~RST) begin // Reset condition
        // Reset the counters and output signals
        // Fix: Reset the counters and output signals correctly
        CLK_50 <= 1'b0; // Reset CLK_50 to 0
        CLK_10 <= 1'b0; // Reset CLK_10 to 0
        CLK_1 <= 1'b0; // Reset CLK_1 to 0
        cnt_50 <= 2'd0; // Reset counter cnt_50 to 0
        cnt_10 <= 6'd0; // Reset counter cnt_10 to 0
        cnt_100 <= 8'd0; // Reset counter cnt_100 to 0
    end else begin // Normal operation
        // Step 3: Generate the 50MHz clock signal (CLK_50)
        // Fix: Toggle CLK_50 every other clock cycle
        if (cnt_50 == 2'd1) begin 
            // Fix: Toggle CLK_50 and reset the counter
            CLK_50 <= ~CLK_50; // Toggle CLK_50
            cnt_50 <= 2'd0; // Reset counter cnt_50 to 0
        end else begin
            // Fix: Increment the counter
            cnt_50 <= cnt_50 + 1'b1; // Increment counter cnt_50
        end

        // Step 4: Generate the 10MHz clock signal (CLK_10)
        // Fix: Toggle CLK_10 every 10 clock cycles
        if (cnt_10 == 6'd9) begin 
            // Fix: Toggle CLK_10 and reset the counter
            CLK_10 <= ~CLK_10; // Toggle CLK_10
            cnt_10 <= 6'd0; // Reset counter cnt_10 to 0
        end else begin
            // Fix: Increment the counter
            cnt_10 <= cnt_10 + 1'b1; // Increment counter cnt_10
        end

        // Step 5: Generate the 1MHz clock signal (CLK_1)
        // Fix: Toggle CLK_1 every 100 clock cycles
        if (cnt_100 == 8'd99) begin 
            // Fix: Toggle CLK_1 and reset the counter
            CLK_1 <= ~CLK_1; // Toggle CLK_1
            cnt_100 <= 8'd0; // Reset counter cnt_100 to 0
        end else begin
            // Fix: Increment the counter
            cnt_100 <= cnt_100 + 1'b1; // Increment counter cnt_100
        end
    end
end

endmodule