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
always @(posedge clk or posedge reset) begin
    if (reset) begin
        pattern_detector <= 4'b0000;
    end else begin
        // Shift in the data bit
        pattern_detector <= {pattern_detector[2:0], data};
        // Check for the pattern 1101
        if (pattern_detector == 4'b1101) begin
            // Transition to the next state to shift in the delay bits
            pattern_detector <= 4'b0000;
        end
    end
end

// Step 3: Shift in the delay bits
reg [3:0] delay;
reg [3:0] delay_shift;
always @(posedge clk or posedge reset) begin
    if (reset) begin
        delay_shift <= 4'b0000;
    end else if (pattern_detector == 4'b1101) begin
        // Shift in the next 4 bits from the data input pin
        delay_shift <= {delay_shift[2:0], data};
        // Store the shifted-in bits in the delay register
        if (delay_shift == 4'b1000) begin
            delay <= delay_shift;
        end
    end else begin
        delay_shift <= 4'b0000;
    end
end

// Step 4: Implement the counting logic
reg [11:0] counter;
always @(posedge clk or posedge reset) begin
    if (reset) begin
        counter <= 12'b0000_0000_0000;
        counting <= 1'b0;
    end else if (pattern_detector == 4'b1101 && delay_shift == 4'b1000) begin
        // Start counting
        counting <= 1'b1;
        counter <= (delay + 1) * 1000 - 1;
    end else if (counting) begin
        // Decrement the counter
        if (counter > 0) begin
            counter <= counter - 1;
        end else begin
            // Counting complete
            counting <= 1'b0;
            done <= 1'b1;
        end
    end
end

// Step 5: Implement the done logic
always @(posedge clk or posedge reset) begin
    if (reset) begin
        done <= 1'b0;
    end else if (done && ack) begin
        // Reset the done signal after acknowledgment
        done <= 1'b0;
    end
end

// Step 6: Implement the reset logic
always @(posedge clk or posedge reset) begin
    if (reset) begin
        // Reset all registers and signals
        pattern_detector <= 4'b0000;
        delay_shift <= 4'b0000;
        delay <= 4'b0000;
        counter <= 12'b0000_0000_0000;
        counting <= 1'b0;
        done <= 1'b0;
        count <= 4'b0000;
    end
end

// Step 7: Implement the output logic
always @(posedge clk) begin
    if (counting) begin
        // Output the current remaining time
        count <= counter[11:8];
    end else begin
        // Output don't-care value when not counting
        count <= 4'b0000;
    end
end

// Step 8: Implement the acknowledgment logic
always @(posedge clk or posedge reset) begin
    if (reset) begin
        // Reset the acknowledgment signal
        ack <= 1'b0;
    end else if (done && ack) begin
        // Reset the timer after acknowledgment
        pattern_detector <= 4'b0000;
        delay_shift <= 4'b0000;
        delay <= 4'b0000;
        counter <= 12'b0000_0000_0000;
        counting <= 1'b0;
        done <= 1'b0;
        count <= 4'b0000;
    end
end

endmodule