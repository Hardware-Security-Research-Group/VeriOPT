module freq_div(
    input CLK_in,
    input RST,
    output reg CLK_50,
    output reg CLK_10,
    output reg CLK_1
);

// Step 1: Declare the module and its ports
// (Already done in the module declaration)

// Step 2: Initialize the counters and output signals
reg [1:0] cnt_10; // Counter for 10MHz clock signal
reg [5:0] cnt_100; // Counter for 1MHz clock signal

// Step 3: Generate the 50MHz clock signal (CLK_50)
// Step 4: Generate the 10MHz clock signal (CLK_10)
// Step 5: Generate the 1MHz clock signal (CLK_1)
always @(posedge CLK_in or negedge RST) begin
    // Step 2: Initialize the counters and output signals
    if (~RST) begin // Reset condition
        // Step 3: Generate the 50MHz clock signal (CLK_50)
        CLK_50 <= 1'b0; // Reset CLK_50 to 0
        // Step 4: Generate the 10MHz clock signal (CLK_10)
        CLK_10 <= 1'b0; // Reset CLK_10 to 0
        cnt_10 <= 2'd0; // Reset counter cnt_10 to 0
        // Step 5: Generate the 1MHz clock signal (CLK_1)
        CLK_1 <= 1'b0; // Reset CLK_1 to 0
        cnt_100 <= 6'd0; // Reset counter cnt_100 to 0
    end else begin // Normal operation
        // Step 3: Generate the 50MHz clock signal (CLK_50)
        CLK_50 <= ~CLK_50; // Toggle CLK_50
        // Step 4: Generate the 10MHz clock signal (CLK_10)
        if (cnt_10 == 4'd4) begin // Check if counter cnt_10 reaches 4
            CLK_10 <= ~CLK_10; // Toggle CLK_10
            cnt_10 <= 2'd0; // Reset counter cnt_10 to 0
        end else begin
            cnt_10 <= cnt_10 + 1'b1; // Increment counter cnt_10
        end
        // Step 5: Generate the 1MHz clock signal (CLK_1)
        if (cnt_100 == 6'd49) begin // Check if counter cnt_100 reaches 49
            CLK_1 <= ~CLK_1; // Toggle CLK_1
            cnt_100 <= 6'd0; // Reset counter cnt_100 to 0
        end else begin
            cnt_100 <= cnt_100 + 1'b1; // Increment counter cnt_100
        end
    end
end

endmodule