module freq_div (
    input CLK_in,
    input RST,
    output reg CLK_50,
    output reg CLK_10,
    output reg CLK_1
);

    // Internal counter for CLK_10 generation
    reg [2:0] cnt_10; // 3 bits are enough to count up to 4

    // Internal counter for CLK_1 generation
    reg [5:0] cnt_100; // 6 bits are enough to count up to 49

    // Implementation Step 3: CLK_50 Generation
    always @(posedge CLK_in or posedge RST) begin
        if (RST) begin
            // Reset CLK_50 to 0 when RST is active
            CLK_50 <= 0;
        end else begin
            // Toggle CLK_50 on every positive edge of CLK_in
            CLK_50 <= ~CLK_50;
        end
    end

    // Implementation Step 4: CLK_10 Generation
    always @(posedge CLK_in or posedge RST) begin
        if (RST) begin
            // Reset CLK_10 and cnt_10 when RST is active
            CLK_10 <= 0;
            cnt_10 <= 0;
        end else if (cnt_10 == 4) begin
            // Toggle CLK_10 and reset cnt_10 when count reaches 4
            CLK_10 <= ~CLK_10;
            cnt_10 <= 0;
        end else begin
            // Increment cnt_10 on every positive edge of CLK_in
            cnt_10 <= cnt_10 + 1;
        end
    end

    // Implementation Step 5: CLK_1 Generation
    always @(posedge CLK_in or posedge RST) begin
        if (RST) begin
            // Reset CLK_1 and cnt_100 when RST is active
            CLK_1 <= 0;
            cnt_100 <= 0;
        end else if (cnt_100 == 49) begin
            // Toggle CLK_1 and reset cnt_100 when count reaches 49
            CLK_1 <= ~CLK_1;
            cnt_100 <= 0;
        end else begin
            // Increment cnt_100 on every positive edge of CLK_in
            cnt_100 <= cnt_100 + 1;
        end
    end

endmodule