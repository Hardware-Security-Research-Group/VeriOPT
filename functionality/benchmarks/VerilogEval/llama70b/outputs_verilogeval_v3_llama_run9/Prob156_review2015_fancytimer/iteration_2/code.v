// Step 1: Define the module and its ports
module TopModule(
    input clk,
    input reset,
    input data,
    output reg [3:0] count,
    output reg counting,
    output reg done,
    input ack
);

// Step 2: Implement the pattern detection logic
reg [3:0] pattern_detector;
reg [3:0] delay;
reg [11:0] counter;
reg [3:0] count_reg;

always @(posedge clk or posedge reset) begin
    if (reset) begin
        pattern_detector <= 4'b0000;
        delay <= 4'b0000;
        counter <= 12'b0000_0000_0000;
        counting <= 1'b0;
        done <= 1'b0;
        count_reg <= 4'b0000;
    end else begin
        // Shift in the data bit
        if (pattern_detector == 4'b1101) begin
            // Fix: Shift in the next 4 bits to determine the duration to delay
            if (data == 1'b1) begin
                delay <= {delay[2:0], 1'b1};
            end else begin
                delay <= {delay[2:0], 1'b0};
            end
            if (delay == 4'b1000) begin
                // Fix: Start counting
                counting <= 1'b1;
                counter <= (delay + 1) * 1000 - 1;
            end
        end else begin
            pattern_detector <= {pattern_detector[2:0], data};
            if (pattern_detector == 4'b1101) begin
                // Fix: Reset the pattern detector
                pattern_detector <= 4'b0000;
            end
        end
    end
end

// Step 3: Implement the counting logic
always @(posedge clk) begin
    if (counting) begin
        if (counter > 0) begin
            // Fix: Decrement the counter
            counter <= counter - 1;
            // Fix: Decrement the count register
            if (count_reg > 0) begin
                count_reg <= count_reg - 1;
            end else begin
                count_reg <= delay;
            end
        end else begin
            // Fix: Counting complete
            counting <= 1'b0;
            done <= 1'b1;
        end
    end
end

// Step 4: Implement the done logic
always @(posedge clk) begin
    if (done && ack) begin
        // Fix: Reset the done signal after acknowledgment
        done <= 1'b0;
        // Fix: Reset the timer
        pattern_detector <= 4'b0000;
        delay <= 4'b0000;
        counter <= 12'b0000_0000_0000;
        counting <= 1'b0;
        count_reg <= 4'b0000;
    end
end

// Step 5: Implement the output logic
always @(posedge clk) begin
    if (counting) begin
        // Fix: Output the current remaining time
        count <= count_reg;
    end else begin
        // Fix: Output don't-care value when not counting
        count <= 4'b0000;
    end
end

endmodule