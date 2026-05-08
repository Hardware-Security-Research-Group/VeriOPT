module TopModule(
    input clk,
    input reset,
    input data,
    output reg [3:0] count,
    output reg counting,
    output reg done,
    input ack
);

// Step 1: Pattern Detection
// Create a state machine to detect the input pattern 1101
reg [1:0] pattern_state;
reg [3:0] pattern_counter;
always @(posedge clk or posedge reset) begin
    if (reset) begin
        pattern_state <= 2'b00;
        pattern_counter <= 4'b0000;
    end else begin
        case (pattern_state)
            2'b00: begin // idle state
                if (data == 1'b1) begin
                    pattern_state <= 2'b01;
                end
            end
            2'b01: begin // first 1 detected
                if (data == 1'b1) begin
                    pattern_state <= 2'b10;
                end else begin
                    pattern_state <= 2'b00;
                end
            end
            2'b10: begin // second 1 detected
                if (data == 1'b0) begin
                    pattern_state <= 2'b11;
                end else begin
                    pattern_state <= 2'b00;
                end
            end
            2'b11: begin // 110 detected
                if (data == 1'b1) begin
                    pattern_state <= 2'b00; // pattern detected, transition to delay extraction state
                    pattern_counter <= 4'b0000;
                end else begin
                    pattern_state <= 2'b00;
                end
            end
        endcase
    end
end

// Step 2: Delay Value Extraction
// Shift in the next 4 bits to determine the delay value
reg [3:0] delay;
reg [3:0] delay_counter;
always @(posedge clk or posedge reset) begin
    if (reset) begin
        delay <= 4'b0000;
        delay_counter <= 4'b0000;
    end else if (pattern_state == 2'b00 && pattern_counter == 4'b0000) begin
        // pattern detected, extract delay value
        if (delay_counter < 4'b1000) begin
            delay_counter <= delay_counter + 1'b1;
            // Fix: Round down the delay value to the nearest multiple of 4
            delay <= {data, delay[3:1]} & 4'b1111;
        end else begin
            delay_counter <= 4'b0000;
        end
    end
end

// Step 3: Counting State
// Assert the counting output signal to indicate that the timer is counting
reg [11:0] counter;
always @(posedge clk or posedge reset) begin
    if (reset) begin
        counter <= 12'b0000_0000_0000;
        counting <= 1'b0;
    end else if (pattern_state == 2'b00 && delay_counter == 4'b1000) begin
        // delay value extracted, start counting
        counting <= 1'b1;
        if (counter < ((delay + 1) * 1000)) begin
            // Fix: Increment the counter by 1 every clock cycle
            counter <= counter + 1'b1;
        end else begin
            counting <= 1'b0;
        end
    end else if (counting == 1'b0) begin
        // Fix: Reset the counter when counting is low
        counter <= 12'b0000_0000_0000;
    end else if (ack == 1'b1) begin
        // Fix: Reset the counter when ack is high
        counter <= 12'b0000_0000_0000;
    end else if (reset == 1'b1) begin
        // Fix: Reset the counter when reset is high
        counter <= 12'b0000_0000_0000;
    end
end

// Step 4: Timeout Detection
// Assert the done output signal when the counter reaches 0
always @(posedge clk or posedge reset) begin
    if (reset) begin
        done <= 1'b0;
    end else if (counting == 1'b0 && counter == 12'b0000_0000_0000) begin
        done <= 1'b1;
    end else if (ack == 1'b1) begin
        // Fix: Reset the done signal when ack is high
        done <= 1'b0;
    end else if (reset == 1'b1) begin
        // Fix: Reset the done signal when reset is high
        done <= 1'b0;
    end
end

// Step 5: Reset State
// Reset the state machine to the initial state when the reset signal is asserted
always @(posedge clk or posedge reset) begin
    if (reset) begin
        // Fix: Reset the count signal when reset is high
        count <= 4'b0000;
    end else if (counting == 1'b1) begin
        // Fix: Output the remaining time
        count <= delay - (counter / 1000);
    end
end

endmodule