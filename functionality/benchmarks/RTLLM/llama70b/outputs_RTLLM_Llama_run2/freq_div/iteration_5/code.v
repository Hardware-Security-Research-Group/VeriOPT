module freq_div(
    input CLK_in,
    input RST,
    output reg CLK_50,
    output reg CLK_10,
    output reg CLK_1
);

// Step 2: Define the counters for frequency division
reg [1:0] cnt_10; // Counter for 10MHz clock
reg [5:0] cnt_100; // Counter for 1MHz clock

// Step 3: Implement the clock divider logic for CLK_50
// On every positive edge of CLK_in or RST, if RST is active, set CLK_50 to 0.
// Otherwise, toggle CLK_50 by inverting its current value.
always @(posedge CLK_in or negedge RST) begin
    // Step 3: Implement the clock divider logic for CLK_50
    if (~RST) begin // If reset is active
        // Fix: Reset CLK_50 to 0 when RST is active
        CLK_50 <= 1'b0; 
    end else begin
        // Toggle CLK_50 on every positive edge of CLK_in
        CLK_50 <= ~CLK_50; 
    end
end

// Step 4: Implement the clock divider logic for CLK_10
// On every positive edge of CLK_in, if RST is active, set CLK_10 to 0 and reset cnt_10 to 0.
// If cnt_10 reaches a value of 4, toggle CLK_10 by inverting its current value and reset cnt_10 to 0.
// Otherwise, increment cnt_10 by 1.
always @(posedge CLK_in) begin
    // Step 4: Implement the clock divider logic for CLK_10
    if (~RST) begin // If reset is active
        // Fix: Reset CLK_10 to 0 and cnt_10 to 0 when RST is active
        CLK_10 <= 1'b0; 
        cnt_10 <= 2'd0; 
    end else if (cnt_10 == 4'd4) begin // If cnt_10 reaches 4
        // Toggle CLK_10 and reset cnt_10 to 0
        CLK_10 <= ~CLK_10; 
        cnt_10 <= 2'd0; 
    end else begin
        // Increment cnt_10 by 1
        cnt_10 <= cnt_10 + 1'b1; 
    end
end

// Step 5: Implement the clock divider logic for CLK_1
// On every positive edge of CLK_in, if RST is active, set CLK_1 to 0 and reset cnt_100 to 0.
// If cnt_100 reaches a value of 49, toggle CLK_1 by inverting its current value and reset cnt_100 to 0.
// Otherwise, increment cnt_100 by 1.
always @(posedge CLK_in) begin
    // Step 5: Implement the clock divider logic for CLK_1
    if (~RST) begin // If reset is active
        // Fix: Reset CLK_1 to 0 and cnt_100 to 0 when RST is active
        CLK_1 <= 1'b0; 
        cnt_100 <= 6'd0; 
    end else if (cnt_100 == 6'd49) begin // If cnt_100 reaches 49
        // Toggle CLK_1 and reset cnt_100 to 0
        CLK_1 <= ~CLK_1; 
        cnt_100 <= 6'd0; 
    end else begin
        // Increment cnt_100 by 1
        cnt_100 <= cnt_100 + 1'b1; 
    end
end

// Remove the separate reset block as it is not needed
// always @(negedge RST) begin
//     // Fix: Reset the counters and output signals when RST is active
//     CLK_50 <= 1'b0;
//     CLK_10 <= 1'b0;
//     CLK_1 <= 1'b0;
//     cnt_10 <= 2'd0;
//     cnt_100 <= 6'd0;
// end

endmodule