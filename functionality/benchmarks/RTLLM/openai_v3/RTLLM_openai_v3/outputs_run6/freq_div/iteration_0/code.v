module freq_div(
    input CLK_in,  // Input clock signal
    input RST,     // Reset signal
    output reg CLK_50, // Output clock signal with a frequency of CLK_in divided by 2
    output reg CLK_10, // Output clock signal with a frequency of CLK_in divided by 10
    output reg CLK_1   // Output clock signal with a frequency of CLK_in divided by 100
);

    // Declare a 3-bit register for the 10MHz counter
    reg [2:0] cnt_10; 

    // Declare a 6-bit register for the 1MHz counter
    reg [5:0] cnt_100;

    // Step 2: CLK_50 Generation
    // Toggle CLK_50 on every positive edge of CLK_in unless RST is active
    always @(posedge CLK_in or posedge RST) begin
        if (RST) begin
            CLK_50 <= 0;  // If reset is active, set CLK_50 to 0
        end else begin
            CLK_50 <= ~CLK_50;  // Otherwise, toggle CLK_50
        end
    end

    // Step 3: CLK_10 Generation
    // Use a counter to divide the clock signal by 10
    always @(posedge CLK_in or posedge RST) begin
        if (RST) begin
            CLK_10 <= 0;  // If reset is active, set CLK_10 to 0
            cnt_10 <= 0;  // Reset the counter for 10MHz
        end else if (cnt_10 == 4) begin
            CLK_10 <= ~CLK_10;  // Toggle CLK_10 when the counter reaches 4
            cnt_10 <= 0;        // Reset the counter
        end else begin
            cnt_10 <= cnt_10 + 1;  // Increment the counter
        end
    end

    // Step 4: CLK_1 Generation
    // Use a counter to divide the clock signal by 100
    always @(posedge CLK_in or posedge RST) begin
        if (RST) begin
            CLK_1 <= 0;  // If reset is active, set CLK_1 to 0
            cnt_100 <= 0;  // Reset the counter for 1MHz
        end else if (cnt_100 == 49) begin
            CLK_1 <= ~CLK_1;  // Toggle CLK_1 when the counter reaches 49
            cnt_100 <= 0;     // Reset the counter
        end else begin
            cnt_100 <= cnt_100 + 1;  // Increment the counter
        end
    end

endmodule