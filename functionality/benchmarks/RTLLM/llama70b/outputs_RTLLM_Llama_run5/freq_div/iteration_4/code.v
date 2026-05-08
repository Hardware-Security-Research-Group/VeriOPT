module freq_div(
    input CLK_in,
    input RST,
    output reg CLK_50,
    output reg CLK_10,
    output reg CLK_1
);

// Step 1: Declare counters for CLK_10 and CLK_1 generation
reg [3:0] cnt_10; // Counter for CLK_10 generation
reg [6:0] cnt_100; // Counter for CLK_1 generation

// Implementation of the frequency divider
always @(posedge CLK_in or posedge RST) begin
    // Step 2: Reset counters and clock signals when RST is active
    if (RST) begin
        // Reset counters and clock signals
        cnt_10 <= 0; // Reset cnt_10 to 0
        cnt_100 <= 0; // Reset cnt_100 to 0
        // Reset clock signals
        CLK_50 <= 0; // Reset CLK_50 to 0
        CLK_10 <= 0; // Reset CLK_10 to 0
        CLK_1 <= 0; // Reset CLK_1 to 0
    end else begin
        // Step 3: Toggle CLK_50 on every positive edge of CLK_in
        CLK_50 <= ~CLK_50; // Toggle CLK_50

        // Step 4: Toggle CLK_10 every 10 cycles of CLK_in
        if (cnt_10 == 9) begin
            // Toggle CLK_10 every 10 cycles
            CLK_10 <= ~CLK_10; // Toggle CLK_10
            cnt_10 <= 0; // Reset cnt_10 to 0
        end else begin
            cnt_10 <= cnt_10 + 1; // Increment cnt_10
        end

        // Step 5: Toggle CLK_1 every 100 cycles of CLK_in
        if (cnt_100 == 99) begin
            // Toggle CLK_1 every 100 cycles
            CLK_1 <= ~CLK_1; // Toggle CLK_1
            cnt_100 <= 0; // Reset cnt_100 to 0
        end else begin
            cnt_100 <= cnt_100 + 1; // Increment cnt_100
        end
    end
end

// Added a fix to prevent the counters from overflowing
always @(posedge CLK_in) begin
    if (cnt_10 > 9) begin
        cnt_10 <= 0;
    end
    if (cnt_100 > 99) begin
        cnt_100 <= 0;
    end
end

// Added an initial block to initialize the counters and clock signals
initial begin
    cnt_10 <= 0;
    cnt_100 <= 0;
    CLK_50 <= 0;
    CLK_10 <= 0;
    CLK_1 <= 0;
end

endmodule