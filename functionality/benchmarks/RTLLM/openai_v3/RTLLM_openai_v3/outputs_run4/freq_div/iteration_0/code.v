module freq_div(
    input CLK_in,    // Input clock signal
    input RST,       // Reset signal
    output reg CLK_50, // Output clock signal: 50 MHz
    output reg CLK_10, // Output clock signal: 10 MHz
    output reg CLK_1   // Output clock signal: 1 MHz
);

    // Step 2: Counter and Clock Signal Declarations
    reg [3:0] cnt_10;     // Counter for 10 MHz clock division (counts from 0 to 4)
    reg [5:0] cnt_100;    // Counter for 1 MHz clock division (counts from 0 to 49)

    // Step 3: CLK_50 Generation
    always @(posedge CLK_in or posedge RST) begin
        if (RST) begin
            CLK_50 <= 0; // Reset CLK_50 to 0
        end else begin
            CLK_50 <= ~CLK_50; // Toggle CLK_50
        end
    end

    // Step 4: CLK_10 Generation
    always @(posedge CLK_in or posedge RST) begin
        if (RST) begin
            CLK_10 <= 0; // Reset CLK_10 to 0
            cnt_10 <= 0;  // Reset cnt_10 to 0
        end else begin
            if (cnt_10 == 4) begin
                CLK_10 <= ~CLK_10; // Toggle CLK_10
                cnt_10 <= 0;       // Reset cnt_10
            end else begin
                cnt_10 <= cnt_10 + 1; // Increment cnt_10
            end
        end
    end

    // Step 5: CLK_1 Generation
    always @(posedge CLK_in or posedge RST) begin
        if (RST) begin
            CLK_1 <= 0; // Reset CLK_1 to 0
            cnt_100 <= 0; // Reset cnt_100 to 0
        end else begin
            if (cnt_100 == 49) begin
                CLK_1 <= ~CLK_1; // Toggle CLK_1
                cnt_100 <= 0;    // Reset cnt_100
            end else begin
                cnt_100 <= cnt_100 + 1; // Increment cnt_100
            end
        end
    end

endmodule