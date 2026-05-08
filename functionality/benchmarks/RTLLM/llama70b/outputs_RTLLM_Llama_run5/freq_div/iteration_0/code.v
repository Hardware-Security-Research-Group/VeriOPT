module freq_div(
    input CLK_in,
    input RST,
    output reg CLK_50,
    output reg CLK_10,
    output reg CLK_1
);

// Step 1: Declare registers for output clock signals
reg [1:0] cnt_10; // Counter for CLK_10 generation
reg [5:0] cnt_100; // Counter for CLK_1 generation

// Implementation of the frequency divider
always @(posedge CLK_in or posedge RST) begin
    // Step 2: CLK_50 Generation
    // On every positive edge of CLK_in or RST, check if RST is active
    if (RST) begin
        // If RST is active, set CLK_50 to 0
        CLK_50 <= 0;
    end else begin
        // Otherwise, toggle CLK_50 by inverting its current value
        CLK_50 <= ~CLK_50;
    end

    // Step 3: CLK_10 Generation
    // On every positive edge of CLK_in or RST, check if RST is active
    if (RST) begin
        // If RST is active, set CLK_10 to 0 and reset cnt_10 to 0
        CLK_10 <= 0;
        cnt_10 <= 0;
    end else if (cnt_10 == 4) begin
        // If cnt_10 reaches a value of 4, toggle CLK_10 by inverting its current value and reset cnt_10 to 0
        CLK_10 <= ~CLK_10;
        cnt_10 <= 0;
    end else begin
        // Otherwise, increment cnt_10 by 1
        cnt_10 <= cnt_10 + 1;
    end

    // Step 4: CLK_1 Generation
    // On every positive edge of CLK_in or RST, check if RST is active
    if (RST) begin
        // If RST is active, set CLK_1 to 0 and reset cnt_100 to 0
        CLK_1 <= 0;
        cnt_100 <= 0;
    end else if (cnt_100 == 49) begin
        // If cnt_100 reaches a value of 49, toggle CLK_1 by inverting its current value and reset cnt_100 to 0
        CLK_1 <= ~CLK_1;
        cnt_100 <= 0;
    end else begin
        // Otherwise, increment cnt_100 by 1
        cnt_100 <= cnt_100 + 1;
    end
end

endmodule