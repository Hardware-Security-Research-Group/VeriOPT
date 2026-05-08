// Step 1: Define the Module Interface
module TopModule (
    input  clk,
    input  reset,
    input  [2:0] s,
    output reg fr2,
    output reg fr1,
    output reg fr0,
    output reg dfr
);

// Step 2: Determine the Water Level and Sensor States
reg [2:0] prev_s; // previous sensor state
reg reset_sync; // synchronize reset signal with clock
// Fix 1: Add a clocked reset signal to ensure synchronous reset
always @(posedge clk) begin
    if (reset) begin
        reset_sync <= 1'b1;
    end else begin
        reset_sync <= 1'b0;
    end
end

// Step 3: Define the Nominal Flow Rate and Supplemental Flow Valve Logic
always @(posedge clk or posedge reset_sync) begin
    // Fix 2: Use the synchronized reset signal instead of the original reset signal
    if (reset_sync) begin
        // Initialize outputs to maximum flow rate
        fr2 <= 1'b1;
        fr1 <= 1'b1;
        fr0 <= 1'b1;
        dfr <= 1'b1;
        prev_s <= 3'b000;
    end else begin
        // Determine the water level based on the sensor inputs
        if (s[2] == 1'b1) begin
            // Above s[2]: no flow rate
            fr2 <= 1'b0;
            fr1 <= 1'b0;
            fr0 <= 1'b0;
            dfr <= 1'b0;
        end else if (s[1] == 1'b1) begin
            // Between s[2] and s[1]: fr0 asserted
            fr2 <= 1'b0;
            fr1 <= 1'b0;
            fr0 <= 1'b1;
            dfr <= 1'b0;
        end else if (s[0] == 1'b1) begin
            // Between s[1] and s[0]: fr0 and fr1 asserted
            fr2 <= 1'b0;
            fr1 <= 1'b1;
            fr0 <= 1'b1;
            dfr <= 1'b0;
        end else begin
            // Below s[0]: fr0, fr1, and fr2 asserted
            fr2 <= 1'b1;
            fr1 <= 1'b1;
            fr0 <= 1'b1;
            dfr <= 1'b0;
        end
        
        // Fix 3: Determine the supplemental flow valve logic
        // If the sensor change indicates that the previous level was lower than the current level, assert dfr
        if (prev_s < s) begin
            // Fix 4: Assert dfr when water level is rising
            dfr <= 1'b1;
        end 
        // If the sensor change indicates that the previous level was higher than the current level, de-assert dfr
        else if (prev_s > s) begin
            // Fix 5: De-assert dfr when water level is falling
            dfr <= 1'b0;
        end 
        // If the sensor change indicates that the previous level was the same as the current level, de-assert dfr
        else begin
            // Fix 6: De-assert dfr when water level is not changing
            dfr <= 1'b0;
        end
        
        // Update previous sensor state
        prev_s <= s;
    end
end

endmodule