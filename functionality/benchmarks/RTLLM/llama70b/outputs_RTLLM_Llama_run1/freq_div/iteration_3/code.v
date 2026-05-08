module freq_div(
    input CLK_in,
    input RST,
    output reg CLK_50,
    output reg CLK_10,
    output reg CLK_1
);

// Step 1: Declare the module and ports
// Module name: freq_div
// Input ports: CLK_in, RST
// Output ports: CLK_50, CLK_10, CLK_1

// Step 2: Initialize the counters and clock signals
// We need a 2-bit counter for CLK_50 because we need to count up to 1
reg [1:0] cnt_50; 
// We need a 3-bit counter for CLK_10 because we need to count up to 4
reg [2:0] cnt_10; 
// We need a 7-bit counter for CLK_1 because we need to count up to 49
reg [6:0] cnt_100; 

// Step 3: Generate the CLK_50 signal
// On every positive edge of CLK_in, if RST is active, set CLK_50 to 0.
// Otherwise, toggle CLK_50 by inverting its current value when the counter cnt_50 reaches 1.
always @(posedge CLK_in) begin
    // Step 3: Generate the CLK_50 signal
    // Fix: Use separate counter for CLK_50 and generate clock signal at positive edge of CLK_in
    if (RST) begin // RST is active
        // Initialize cnt_50 to 0 and CLK_50 to 0 when RST is active
        // This is the reset condition, where we initialize the counters and output signals
        cnt_50 <= 0; 
        CLK_50 <= 0; 
    end else begin
        // Increment the counter cnt_50 by 1
        // This is the normal operation, where we increment the counter and toggle the output signal
        if (cnt_50 == 1) begin 
            // Reset the counter cnt_50 to 0 and toggle CLK_50 by inverting its current value
            // This is the condition where we toggle the output signal
            cnt_50 <= 0; 
            CLK_50 <= ~CLK_50; 
        end else begin
            cnt_50 <= cnt_50 + 1; 
        end
    end
end

// Step 4: Generate the CLK_10 signal
// On every positive edge of CLK_in, if RST is active, set CLK_10 to 0 and reset the counter cnt_10 to 0.
// If the counter cnt_10 reaches a value of 4, toggle CLK_10 by inverting its current value and reset the counter cnt_10 to 0.
// Otherwise, increment the counter cnt_10 by 1.
always @(posedge CLK_in) begin
    // Step 4: Generate the CLK_10 signal
    // Fix: Use separate counter for CLK_10 and generate clock signal at positive edge of CLK_in
    if (RST) begin // RST is active
        // Initialize cnt_10 to 0 and CLK_10 to 0 when RST is active
        // This is the reset condition, where we initialize the counters and output signals
        cnt_10 <= 0; 
        CLK_10 <= 0; 
    end else begin
        // Increment the counter cnt_10 by 1
        // This is the normal operation, where we increment the counter and toggle the output signal
        if (cnt_10 == 4) begin 
            // Reset the counter cnt_10 to 0 and toggle CLK_10 by inverting its current value
            // This is the condition where we toggle the output signal
            cnt_10 <= 0; 
            CLK_10 <= ~CLK_10; 
        end else begin
            cnt_10 <= cnt_10 + 1; 
        end
    end
end

// Step 5: Generate the CLK_1 signal
// On every positive edge of CLK_in, if RST is active, set CLK_1 to 0 and reset the counter cnt_100 to 0.
// If the counter cnt_100 reaches a value of 49, toggle CLK_1 by inverting its current value and reset the counter cnt_100 to 0.
// Otherwise, increment the counter cnt_100 by 1.
always @(posedge CLK_in) begin
    // Step 5: Generate the CLK_1 signal
    // Fix: Use separate counter for CLK_1 and generate clock signal at positive edge of CLK_in
    if (RST) begin // RST is active
        // Initialize cnt_100 to 0 and CLK_1 to 0 when RST is active
        // This is the reset condition, where we initialize the counters and output signals
        cnt_100 <= 0; 
        CLK_1 <= 0; 
    end else begin
        // Increment the counter cnt_100 by 1
        // This is the normal operation, where we increment the counter and toggle the output signal
        if (cnt_100 == 49) begin 
            // Reset the counter cnt_100 to 0 and toggle CLK_1 by inverting its current value
            // This is the condition where we toggle the output signal
            cnt_100 <= 0; 
            CLK_1 <= ~CLK_1; 
        end else begin
            cnt_100 <= cnt_100 + 1; 
        end
    end
end

// Step 6: Reset counters and clock signals when RST is active
always @(posedge RST) begin
    // Fix: Reset counters and clock signals when RST is active
    cnt_50 <= 0;
    cnt_10 <= 0;
    cnt_100 <= 0;
    CLK_50 <= 0;
    CLK_10 <= 0;
    CLK_1 <= 0;
end

endmodule