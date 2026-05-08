module freq_div(
    input CLK_in,
    input RST,
    output reg CLK_50,
    output reg CLK_10,
    output reg CLK_1
);

// Step 2: Declare the counters and signals
reg [1:0] cnt_50; // Counter to divide the input clock frequency by 2
reg [2:0] cnt_10; // Counter to divide the input clock frequency by 10
reg [5:0] cnt_100; // Counter to divide the input clock frequency by 100

// Initialize output signals to 0
// Fix: Initialize counters to 0 to avoid unknown values
initial begin
    CLK_50 = 1'b0; // Initialize CLK_50 to 0
    CLK_10 = 1'b0; // Initialize CLK_10 to 0
    CLK_1 = 1'b0; // Initialize CLK_1 to 0
    cnt_50 = 2'd0; // Initialize cnt_50 to 0
    cnt_10 = 3'd0; // Initialize cnt_10 to 0
    cnt_100 = 6'd0; // Initialize cnt_100 to 0
end

// Step 3: Implement the CLK_50 generation logic
// On every positive edge of CLK_in or RST, if RST is active, set CLK_50 to 0
// Otherwise, toggle CLK_50 by inverting its current value
always @(posedge CLK_in or negedge RST) begin
    // Implementation of Step 3
    if (!RST) begin
        // Fix: Reset cnt_50 to 0 when RST is active
        CLK_50 <= 1'b0; 
        cnt_50 <= 2'd0;
    end else begin
        // Fix: Toggle CLK_50 by inverting its current value every two clocks
        if (cnt_50 == 2'd1) begin
            // Toggle CLK_50 by inverting its current value
            CLK_50 <= ~CLK_50;
            cnt_50 <= 2'd0;
        end else begin
            cnt_50 <= cnt_50 + 1'd1; // Increment cnt_50 by 1
        end
    end
end

// Step 4: Implement the CLK_10 generation logic
// On every positive edge of CLK_in or RST, if RST is active, set CLK_10 to 0 and reset cnt_10 to 0
// If cnt_10 reaches a value of 9, toggle CLK_10 by inverting its current value and reset cnt_10 to 0
// Otherwise, increment cnt_10 by 1
always @(posedge CLK_in or negedge RST) begin
    // Implementation of Step 4
    if (!RST) begin
        // Fix: Reset cnt_10 to 0 when RST is active
        CLK_10 <= 1'b0;
        cnt_10 <= 3'd0;
    end else begin
        // Fix: Toggle CLK_10 by inverting its current value every 10 clocks
        if (cnt_10 == 3'd9) begin
            // Toggle CLK_10 by inverting its current value
            CLK_10 <= ~CLK_10;
            cnt_10 <= 3'd0;
        end else begin
            // Increment cnt_10 by 1
            cnt_10 <= cnt_10 + 1'd1;
        end
    end
end

// Step 5: Implement the CLK_1 generation logic
// On every positive edge of CLK_in or RST, if RST is active, set CLK_1 to 0 and reset cnt_100 to 0
// If cnt_100 reaches a value of 99, toggle CLK_1 by inverting its current value and reset cnt_100 to 0
// Otherwise, increment cnt_100 by 1
always @(posedge CLK_in or negedge RST) begin
    // Implementation of Step 5
    if (!RST) begin
        // Fix: Reset cnt_100 to 0 when RST is active
        CLK_1 <= 1'b0;
        cnt_100 <= 6'd0;
    end else begin
        // Fix: Toggle CLK_1 by inverting its current value every 100 clocks
        if (cnt_100 == 6'd99) begin
            // Toggle CLK_1 by inverting its current value
            CLK_1 <= ~CLK_1;
            cnt_100 <= 6'd0;
        end else begin
            // Increment cnt_100 by 1
            cnt_100 <= cnt_100 + 1'd1;
        end
    end
end

endmodule