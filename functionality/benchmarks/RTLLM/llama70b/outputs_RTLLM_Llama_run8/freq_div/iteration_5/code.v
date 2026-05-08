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

// Fix: Use a separate always block for the reset condition
always @(negedge RST or posedge RST) begin
    // Fix: Check for reset condition and reset counters and signals
    if (!RST) begin
        // reset counters and signals
        cnt_10 <= 0;
        cnt_100 <= 0;
        CLK_50 <= 0;
        CLK_10 <= 0;
        CLK_1 <= 0;
    end
end

// Fix: Use a separate always block for the update condition
always @(posedge CLK_in) begin
    // Fix: Check for reset condition before updating counters and signals
    if (RST) begin
        // do nothing
    end else begin
        // Update counters and signals
        // Fix: Toggle CLK_50
        CLK_50 <= ~CLK_50;

        // Fix: Update CLK_10
        if (cnt_10 == 4) begin
            // toggle CLK_10 and reset cnt_10
            CLK_10 <= ~CLK_10;
            cnt_10 <= 0;
        end else begin
            // increment cnt_10
            cnt_10 <= cnt_10 + 1;
        end

        // Fix: Update CLK_1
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