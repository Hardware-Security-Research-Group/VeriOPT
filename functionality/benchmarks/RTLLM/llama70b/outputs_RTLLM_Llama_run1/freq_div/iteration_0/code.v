module freq_div(
    input CLK_in,
    input RST,
    output reg CLK_50,
    output reg CLK_10,
    output reg CLK_1
);

// Step 1: Declare the module and ports
// Module name: freq_div
// Input ports: CLK_in, RST
// Output ports: CLK_50, CLK_10, CLK_1

// Step 2: Initialize the counters and clock signals
reg [1:0] cnt_10; // counter for CLK_10
reg [5:0] cnt_100; // counter for CLK_1

// Step 3: Generate the CLK_50 signal
// On every positive edge of CLK_in or RST, if RST is active, set CLK_50 to 0.
// Otherwise, toggle CLK_50 by inverting its current value.
always @(posedge CLK_in or negedge RST) begin
    // Step 3: Generate the CLK_50 signal
    if (~RST) begin // RST is active
        CLK_50 <= 0; // set CLK_50 to 0
    end else begin
        CLK_50 <= ~CLK_50; // toggle CLK_50
    end

    // Step 4: Generate the CLK_10 signal
    // On every positive edge of CLK_in or RST, if RST is active, set CLK_10 to 0 and reset the counter cnt_10 to 0.
    // If the counter cnt_10 reaches a value of 4, toggle CLK_10 by inverting its current value and reset the counter cnt_10 to 0.
    // Otherwise, increment the counter cnt_10 by 1.
    if (~RST) begin // RST is active
        CLK_10 <= 0; // set CLK_10 to 0
        cnt_10 <= 0; // reset the counter cnt_10 to 0
    end else if (cnt_10 == 4) begin // counter cnt_10 reaches a value of 4
        CLK_10 <= ~CLK_10; // toggle CLK_10
        cnt_10 <= 0; // reset the counter cnt_10 to 0
    end else begin
        cnt_10 <= cnt_10 + 1; // increment the counter cnt_10 by 1
    end

    // Step 5: Generate the CLK_1 signal
    // On every positive edge of CLK_in or RST, if RST is active, set CLK_1 to 0 and reset the counter cnt_100 to 0.
    // If the counter cnt_100 reaches a value of 49, toggle CLK_1 by inverting its current value and reset the counter cnt_100 to 0.
    // Otherwise, increment the counter cnt_100 by 1.
    if (~RST) begin // RST is active
        CLK_1 <= 0; // set CLK_1 to 0
        cnt_100 <= 0; // reset the counter cnt_100 to 0
    end else if (cnt_100 == 49) begin // counter cnt_100 reaches a value of 49
        CLK_1 <= ~CLK_1; // toggle CLK_1
        cnt_100 <= 0; // reset the counter cnt_100 to 0
    end else begin
        cnt_100 <= cnt_100 + 1; // increment the counter cnt_100 by 1
    end
end

endmodule