module freq_div(
    input CLK_in,
    input RST,
    output reg CLK_50,
    output reg CLK_10,
    output reg CLK_1
);

// Step 2: Declare the counters and signals
reg [1:0] cnt_10; // Counter to divide the input clock frequency by 10
reg [5:0] cnt_100; // Counter to divide the input clock frequency by 100

// Step 3: Implement the CLK_50 generation logic
// On every positive edge of CLK_in, if RST is active, set CLK_50 to 0.
// Otherwise, toggle CLK_50 by inverting its current value.
always @(posedge CLK_in) begin
    // Fix: Check for RST and reset CLK_50 if necessary
    if (RST) begin // Step 3a: Reset CLK_50 on RST
        CLK_50 <= 1'b0; // Fix: Reset CLK_50 to 0 when RST is high
    end else begin // Step 3b: Toggle CLK_50 on every positive edge of CLK_in
        CLK_50 <= ~CLK_50;
    end
end

// Step 4: Implement the CLK_10 generation logic
// On every positive edge of CLK_in, if RST is active, set CLK_10 to 0 and reset cnt_10 to 0.
// If cnt_10 reaches a value of 4, toggle CLK_10 by inverting its current value and reset cnt_10 to 0.
// Otherwise, increment cnt_10 by 1.
always @(posedge CLK_in) begin
    // Fix: Check for RST and reset CLK_10 and cnt_10 if necessary
    if (RST) begin // Step 4a: Reset CLK_10 and cnt_10 on RST
        CLK_10 <= 1'b0; // Fix: Reset CLK_10 to 0 when RST is high
        cnt_10 <= 2'd0; // Fix: Reset cnt_10 to 0 when RST is high
    end else begin // Step 4b: Increment cnt_10 and toggle CLK_10 if necessary
        if (cnt_10 == 2'd4) begin // Step 4c: Toggle CLK_10 and reset cnt_10 if cnt_10 reaches 4
            CLK_10 <= ~CLK_10;
            cnt_10 <= 2'd0;
        end else begin // Step 4d: Increment cnt_10
            cnt_10 <= cnt_10 + 1'b1;
        end
    end
end

// Step 5: Implement the CLK_1 generation logic
// On every positive edge of CLK_in, if RST is active, set CLK_1 to 0 and reset cnt_100 to 0.
// If cnt_100 reaches a value of 49, toggle CLK_1 by inverting its current value and reset cnt_100 to 0.
// Otherwise, increment cnt_100 by 1.
always @(posedge CLK_in) begin
    // Fix: Check for RST and reset CLK_1 and cnt_100 if necessary
    if (RST) begin // Step 5a: Reset CLK_1 and cnt_100 on RST
        CLK_1 <= 1'b0; // Fix: Reset CLK_1 to 0 when RST is high
        cnt_100 <= 6'd0; // Fix: Reset cnt_100 to 0 when RST is high
    end else begin // Step 5b: Increment cnt_100 and toggle CLK_1 if necessary
        if (cnt_100 == 6'd49) begin // Step 5c: Toggle CLK_1 and reset cnt_100 if cnt_100 reaches 49
            CLK_1 <= ~CLK_1;
            cnt_100 <= 6'd0;
        end else begin // Step 5d: Increment cnt_100
            cnt_100 <= cnt_100 + 1'b1;
        end
    end
end

// Reset logic
// Fix: Use a separate always block to handle the reset logic
// Fix: Check for RST and reset all signals to 0 when RST is high
always @(*) begin
    if (RST) begin
        // Fix: Reset all signals to 0 when RST is high
        CLK_50 <= 1'b0;
        CLK_10 <= 1'b0;
        CLK_1 <= 1'b0;
        cnt_10 <= 2'd0;
        cnt_100 <= 6'd0;
    end
end

endmodule