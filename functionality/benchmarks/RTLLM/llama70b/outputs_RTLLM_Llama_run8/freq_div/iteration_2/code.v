module freq_div(
    input CLK_in,
    input RST,
    output reg CLK_50,
    output reg CLK_10,
    output reg CLK_1
);

// Step 1: Declare the counters and signals
reg [1:0] cnt_10; // counter for CLK_10
reg [5:0] cnt_100; // counter for CLK_1

// Step 2: Implement the clock generation logic for CLK_50, CLK_10, and CLK_1
// Fix: Reset counters and signals only on the negative edge of RST
always @(negedge RST) begin
    // reset counters and signals
    cnt_10 <= 0;
    cnt_100 <= 0;
    CLK_50 <= 0;
    CLK_10 <= 0;
    CLK_1 <= 0;
    // Fix: Added comments to explain the purpose of this block
    // This block resets the counters and signals when the reset signal is asserted
end

// Fix: Update counters and signals only on the positive edge of CLK_in
always @(posedge CLK_in) begin
    // Update counters and signals
    // Fix: Added comments to explain the purpose of this block
    // This block updates the counters and signals on every positive edge of the clock signal
    if (RST == 0) begin
        // reset counters and signals
        cnt_10 <= 0;
        cnt_100 <= 0;
        CLK_50 <= 0;
        CLK_10 <= 0;
        CLK_1 <= 0;
    end else begin
        // toggle CLK_50
        CLK_50 <= ~CLK_50;

        // Update CLK_10
        if (cnt_10 == 4) begin
            // toggle CLK_10 and reset cnt_10
            CLK_10 <= ~CLK_10;
            cnt_10 <= 0;
        end else begin
            // increment cnt_10
            cnt_10 <= cnt_10 + 1;
        end

        // Update CLK_1
        if (cnt_100 == 49) begin
            // toggle CLK_1 and reset cnt_100
            CLK_1 <= ~CLK_1;
            cnt_100 <= 0;
        end else begin
            // increment cnt_100
            cnt_100 <= cnt_100 + 1;
        end
    end
end

endmodule