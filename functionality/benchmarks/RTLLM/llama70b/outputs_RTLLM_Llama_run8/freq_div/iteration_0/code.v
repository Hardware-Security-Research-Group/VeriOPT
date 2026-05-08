module freq_div(
    input CLK_in,
    input RST,
    output reg CLK_50,
    output reg CLK_10,
    output reg CLK_1
);

// Step 1: Declare the counters and signals
reg [1:0] cnt_10; // counter for CLK_10
reg [5:0] cnt_100; // counter for CLK_1

// Step 2: Implement the clock generation logic for CLK_50
// On every positive edge of CLK_in or RST, if RST is active, set CLK_50 to 0.
// Otherwise, toggle CLK_50 by inverting its current value.
always @(posedge CLK_in or negedge RST) begin
    // Step 3: Implement clock generation logic for CLK_50
    if (!RST) begin
        CLK_50 <= 1'b0; // reset CLK_50 to 0 when RST is active
    end else begin
        // toggle CLK_50 by inverting its current value
        CLK_50 <= ~CLK_50;
    end
end

// Step 4: Implement the clock generation logic for CLK_10
// On every positive edge of CLK_in or RST, if RST is active, set CLK_10 to 0 and reset cnt_10 to 0.
// If cnt_10 reaches a value of 4, toggle CLK_10 by inverting its current value and reset cnt_10 to 0.
// Otherwise, increment cnt_10 by 1.
always @(posedge CLK_in or negedge RST) begin
    if (!RST) begin
        // reset CLK_10 to 0 and cnt_10 to 0 when RST is active
        CLK_10 <= 1'b0;
        cnt_10 <= 2'd0;
    end else begin
        if (cnt_10 == 2'd4) begin
            // toggle CLK_10 by inverting its current value and reset cnt_10 to 0
            CLK_10 <= ~CLK_10;
            cnt_10 <= 2'd0;
        end else begin
            // increment cnt_10 by 1
            cnt_10 <= cnt_10 + 1'b1;
        end
    end
end

// Step 5: Implement the clock generation logic for CLK_1
// On every positive edge of CLK_in or RST, if RST is active, set CLK_1 to 0 and reset cnt_100 to 0.
// If cnt_100 reaches a value of 49, toggle CLK_1 by inverting its current value and reset cnt_100 to 0.
// Otherwise, increment cnt_100 by 1.
always @(posedge CLK_in or negedge RST) begin
    if (!RST) begin
        // reset CLK_1 to 0 and cnt_100 to 0 when RST is active
        CLK_1 <= 1'b0;
        cnt_100 <= 6'd0;
    end else begin
        if (cnt_100 == 6'd49) begin
            // toggle CLK_1 by inverting its current value and reset cnt_100 to 0
            CLK_1 <= ~CLK_1;
            cnt_100 <= 6'd0;
        end else begin
            // increment cnt_100 by 1
            cnt_100 <= cnt_100 + 1'b1;
        end
    end
end

endmodule