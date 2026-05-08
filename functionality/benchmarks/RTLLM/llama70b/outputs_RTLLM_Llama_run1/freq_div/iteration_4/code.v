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

// Step 3: Generate the clock signals
// On every positive edge of CLK_in or RST, if RST is active, reset the counters and output signals.
// Otherwise, generate the clock signals based on the counters.
always @(posedge CLK_in or posedge RST) begin
    // Step 3: Generate the clock signals
    // Fix: Use a single always block to generate all clock signals and reset counters and output signals
    if (RST) begin // RST is active
        // Reset the counters and output signals when RST is active
        // This is the reset condition, where we initialize the counters and output signals
        cnt_50 <= 0; 
        cnt_10 <= 0; 
        cnt_100 <= 0; 
        CLK_50 <= 0; 
        CLK_10 <= 0; 
        CLK_1 <= 0; 
    end else begin
        // Generate the clock signals based on the counters
        // This is the normal operation, where we increment the counters and toggle the output signals
        if (cnt_50 == 1) begin 
            // Reset the counter cnt_50 to 0 and toggle CLK_50 by inverting its current value
            // This is the condition where we toggle the output signal
            cnt_50 <= 0; 
            CLK_50 <= ~CLK_50; 
        end else begin
            cnt_50 <= cnt_50 + 1; 
        end
        if (cnt_10 == 4) begin 
            // Reset the counter cnt_10 to 0 and toggle CLK_10 by inverting its current value
            // This is the condition where we toggle the output signal
            cnt_10 <= 0; 
            CLK_10 <= ~CLK_10; 
        end else begin
            cnt_10 <= cnt_10 + 1; 
        end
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

endmodule