module freq_div(
    input CLK_in,  // Input clock signal
    input RST,     // Reset signal
    output reg CLK_50, // Output clock signal with a frequency of CLK_in divided by 2
    output reg CLK_10, // Output clock signal with a frequency of CLK_in divided by 10
    output reg CLK_1   // Output clock signal with a frequency of CLK_in divided by 100
);

// Parameter Definitions
parameter CNT_10_MAX = 4;  // Maximum count for CLK_10 generation
parameter CNT_100_MAX = 49; // Maximum count for CLK_1 generation

// Register Declarations
reg [2:0] cnt_10;  // Counter for CLK_10 generation
reg [5:0] cnt_100; // Counter for CLK_1 generation

// Always Block for CLK_50 Generation
always @(posedge CLK_in or posedge RST) begin
    if (RST) begin
        CLK_50 <= 0;  // Reset CLK_50
    end else begin
        CLK_50 <= ~CLK_50;  // Toggle CLK_50
    end
end

// Always Block for CLK_10 Generation
always @(posedge CLK_in or posedge RST) begin
    if (RST) begin
        CLK_10 <= 0;  // Reset CLK_10
        cnt_10 <= 0;  // Reset cnt_10
    end else if (cnt_10 == CNT_10_MAX) begin
        CLK_10 <= ~CLK_10;  // Toggle CLK_10
        cnt_10 <= 0;        // Reset cnt_10
    end else begin
        cnt_10 <= cnt_10 + 1;  // Increment cnt_10
    end
end

// Always Block for CLK_1 Generation
always @(posedge CLK_in or posedge RST) begin
    if (RST) begin
        CLK_1 <= 0;  // Reset CLK_1
        cnt_100 <= 0; // Reset cnt_100
    end else if (cnt_100 == CNT_100_MAX) begin
        CLK_1 <= ~CLK_1;  // Toggle CLK_1
        cnt_100 <= 0;     // Reset cnt_100
    end else begin
        cnt_100 <= cnt_100 + 1;  // Increment cnt_100
    end
end

endmodule