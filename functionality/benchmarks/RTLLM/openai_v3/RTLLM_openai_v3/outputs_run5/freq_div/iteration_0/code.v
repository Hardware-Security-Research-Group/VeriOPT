// Frequency Divider Module

module freq_div(
    input CLK_in,  // Input clock signal
    input RST,     // Reset signal
    output reg CLK_50, // Output clock divided by 2
    output reg CLK_10, // Output clock divided by 10
    output reg CLK_1   // Output clock divided by 100
);

    // Step 1: Declare counters for clock division
    reg [3:0] cnt_10;     // Counter for dividing by 10 (4 bits are sufficient)
    reg [6:0] cnt_100;    // Counter for dividing by 100 (7 bits are sufficient)

    // Step 3: Generate CLK_50
    always @(posedge CLK_in or posedge RST) begin
        if (RST) begin
            // Reset condition
            CLK_50 <= 0;
        end else begin
            // Toggle CLK_50 on each positive edge
            CLK_50 <= ~CLK_50;
        end
    end

    // Step 4: Generate CLK_10
    always @(posedge CLK_in or posedge RST) begin
        if (RST) begin
            // Reset condition
            CLK_10 <= 0;
            cnt_10 <= 0;
        end else if (cnt_10 == 4) begin
            // Toggle CLK_10 and reset counter when cnt_10 reaches 4
            CLK_10 <= ~CLK_10;
            cnt_10 <= 0;
        end else begin
            // Increment counter
            cnt_10 <= cnt_10 + 1;
        end
    end

    // Step 5: Generate CLK_1
    always @(posedge CLK_in or posedge RST) begin
        if (RST) begin
            // Reset condition
            CLK_1 <= 0;
            cnt_100 <= 0;
        end else if (cnt_100 == 49) begin
            // Toggle CLK_1 and reset counter when cnt_100 reaches 49
            CLK_1 <= ~CLK_1;
            cnt_100 <= 0;
        end else begin
            // Increment counter
            cnt_100 <= cnt_100 + 1;
        end
    end

endmodule