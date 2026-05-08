module freq_div (
    input CLK_in,  // Input clock signal
    input RST,     // Reset signal
    output reg CLK_50,  // Output clock signal with a frequency of CLK_in divided by 2
    output reg CLK_10,  // Output clock signal with a frequency of CLK_in divided by 10
    output reg CLK_1    // Output clock signal with a frequency of CLK_in divided by 100
);

    // Declare a 3-bit counter for CLK_10 generation
    reg [2:0] cnt_10;

    // Declare a 6-bit counter for CLK_1 generation
    reg [5:0] cnt_100;

    // Step 3: CLK_50 Generation
    // This always block toggles the CLK_50 output on every positive edge of CLK_in or reset
    always @(posedge CLK_in or posedge RST) begin
        if (RST) begin
            // If reset is active, set CLK_50 to 0
            CLK_50 <= 0;
        end else begin
            // Toggle CLK_50 on every positive edge of CLK_in
            CLK_50 <= ~CLK_50;
        end
    end

    // Step 4: CLK_10 Generation
    // This always block manages the generation of the 10MHz clock signal
    always @(posedge CLK_in or posedge RST) begin
        if (RST) begin
            // If reset is active, set CLK_10 to 0 and reset cnt_10
            CLK_10 <= 0;
            cnt_10 <= 0;
        end else if (cnt_10 == 4) begin
            // If cnt_10 reaches 4, toggle CLK_10 and reset cnt_10
            CLK_10 <= ~CLK_10;
            cnt_10 <= 0;
        end else begin
            // Otherwise, increment cnt_10
            cnt_10 <= cnt_10 + 1;
        end
    end

    // Step 5: CLK_1 Generation
    // This always block manages the generation of the 1MHz clock signal
    always @(posedge CLK_in or posedge RST) begin
        if (RST) begin
            // If reset is active, set CLK_1 to 0 and reset cnt_100
            CLK_1 <= 0;
            cnt_100 <= 0;
        end else if (cnt_100 == 49) begin
            // If cnt_100 reaches 49, toggle CLK_1 and reset cnt_100
            CLK_1 <= ~CLK_1;
            cnt_100 <= 0;
        end else begin
            // Otherwise, increment cnt_100
            cnt_100 <= cnt_100 + 1;
        end
    end

endmodule