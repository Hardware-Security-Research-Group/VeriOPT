module freq_div(
    input CLK_in,
    input RST,
    output reg CLK_50,
    output reg CLK_10,
    output reg CLK_1
);

// Step 1: Declare counters for CLK_10 and CLK_1 generation
reg [1:0] cnt_10; // Counter for CLK_10 generation
reg [5:0] cnt_100; // Counter for CLK_1 generation

// Implementation of the frequency divider
always @(posedge CLK_in or posedge RST) begin
    // Step 2: Reset counters and clock signals when RST is active
    if (RST) begin
        // Reset counters
        cnt_10 <= 0; // Reset cnt_10 to 0
        cnt_100 <= 0; // Reset cnt_100 to 0
        // Reset clock signals
        CLK_50 <= 0; // Reset CLK_50 to 0
        CLK_10 <= 0; // Reset CLK_10 to 0
        CLK_1 <= 0; // Reset CLK_1 to 0
    end else begin
        // Step 3: Toggle CLK_50 on every positive edge of CLK_in
        CLK_50 <= ~CLK_50; // Toggle CLK_50

        // Step 4: Toggle CLK_10 every 5 cycles of CLK_in (to get 10MHz from 100MHz)
        if (cnt_10 == 4) begin
            CLK_10 <= ~CLK_10; // Toggle CLK_10
            cnt_10 <= 0; // Reset cnt_10 to 0
        end else begin
            cnt_10 <= cnt_10 + 1; // Increment cnt_10
        end

        // Step 5: Toggle CLK_1 every 50 cycles of CLK_in (to get 1MHz from 100MHz, but we are using 50 cycles instead of 100 because it's a 50% duty cycle)
        if (cnt_100 == 49) begin
            CLK_1 <= ~CLK_1; // Toggle CLK_1
            cnt_100 <= 0; // Reset cnt_100 to 0
        end else begin
            cnt_100 <= cnt_100 + 1; // Increment cnt_100
        end
    end
end

endmodule