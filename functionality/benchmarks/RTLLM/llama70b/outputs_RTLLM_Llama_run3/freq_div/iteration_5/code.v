// Step 1: Declare the module and its ports
module freq_div(
    input CLK_in,
    input RST,
    output reg CLK_50,
    output reg CLK_10,
    output reg CLK_1
);

// Step 2: Declare the registers and counters
reg [1:0] cnt_10; // Counter for CLK_10 generation
reg [6:0] cnt_100; // Counter for CLK_1 generation

// Step 3: Implement the reset logic
always @(posedge CLK_in or negedge RST) begin
    // Step 3: Reset all registers and counters to their initial values
    if (~RST) begin
        // Reset all signals to 0
        CLK_50 <= 0; 
        CLK_10 <= 0; 
        CLK_1 <= 0; 
        cnt_10 <= 0; 
        cnt_100 <= 0; 
    end else begin
        // Step 4: Implement the CLK_50 generation
        // Fix: Toggle CLK_50 by inverting its current value
        // This will generate a 50 MHz clock from a 100 MHz input clock
        CLK_50 <= ~CLK_50;

        // Step 5: Implement the CLK_10 generation
        // Fix: Only toggle CLK_10 when cnt_10 reaches 9
        // This will generate a 10 MHz clock from a 100 MHz input clock
        if (cnt_10 == 9) begin
            // Toggle CLK_10 by inverting its current value
            CLK_10 <= ~CLK_10;
            // Reset cnt_10 to 0
            cnt_10 <= 0;
        end else begin
            // Increment cnt_10 by 1
            cnt_10 <= cnt_10 + 1;
        end

        // Step 6: Implement the CLK_1 generation
        // Fix: Only toggle CLK_1 when cnt_100 reaches 99
        // This will generate a 1 MHz clock from a 100 MHz input clock
        if (cnt_100 == 99) begin
            // Toggle CLK_1 by inverting its current value
            CLK_1 <= ~CLK_1;
            // Reset cnt_100 to 0
            cnt_100 <= 0;
        end else begin
            // Increment cnt_100 by 1
            if (CLK_50 == 1) begin
                // Increment cnt_100 only when CLK_50 is high
                cnt_100 <= cnt_100 + 1;
            end
        end
    end
end

// Step 7: Assign the output ports
// The output ports are already assigned in the always block

endmodule