// Implementation Step 1: Declare the module TopModule with the given interface
module TopModule(
    input clk,
    input reset,
    input data,
    output reg [3:0] count,
    output reg counting,
    output reg done,
    input ack
);

// Implementation Step 2: Implement the serial pattern detection
reg [3:0] state; // 0: IDLE, 1: BIT1, 2: BIT2, 3: BIT3, 4: DETECTED
reg [3:0] delay;
reg [11:0] counter; // counter to count for exactly (delay[3:0] + 1) * 1000 clock cycles
reg [3:0] remaining_time; // output the current remaining time

// Implementation Step 3: Implement the delay counter
always @(posedge clk or posedge reset) begin
    if (reset) begin
        // Implementation Step 6: Implement the reset logic
        // Fix: Reset the state, delay, counter, remaining_time, counting, and done when reset is high
        state <= 0;
        delay <= 0;
        counter <= 0;
        remaining_time <= 0;
        counting <= 0;
        done <= 0;
    end else begin
        case (state)
            0: begin // IDLE state
                if (data) begin
                    state <= 1;
                end
            end
            1: begin // BIT1 state
                if (data) begin
                    state <= 2;
                end else begin
                    state <= 0;
                end
            end
            2: begin // BIT2 state
                if (~data) begin
                    state <= 3;
                end else begin
                    state <= 0;
                end
            end
            3: begin // BIT3 state
                if (data) begin
                    state <= 4; // DETECTED state
                    delay <= 0;
                end else begin
                    state <= 0;
                end
            end
            4: begin // DETECTED state
                if (delay < 4'd15) begin
                    delay <= {delay[2:0], data};
                end else begin
                    state <= 5; // COUNTING state
                    counter <= (delay + 1) * 1000;
                    remaining_time <= delay;
                    counting <= 1;
                end
            end
            5: begin // COUNTING state
                if (counter > 0) begin
                    counter <= counter - 1;
                    if (counter % 1000 == 0) begin
                        remaining_time <= remaining_time - 1;
                    end
                end else begin
                    counting <= 0;
                    done <= 1;
                end
            end
        endcase
    end
end

// Implementation Step 4: Implement the counter
always @(posedge clk) begin
    if (counting) begin
        // Fix: Use remaining_time to assign count
        count <= remaining_time;
    end else begin
        count <= 0;
    end
end

// Implementation Step 5: Implement the counting output and done signal
always @(posedge clk) begin
    if (done && ack) begin
        // Fix: Properly reset counter and remaining_time when done is asserted and ack is high
        counter <= 0;
        remaining_time <= 0;
        done <= 0;
        state <= 0;
    end
end

// Fix: Only assign done when counter is 0
always @(posedge clk) begin
    if (counter == 0 && counting) begin
        done <= 1;
    end else begin
        done <= 0;
    end
end

// Fix: Handle the case where the input pattern is not detected
always @(posedge clk) begin
    if (state == 0 && ~data) begin
        // Fix: Reset the state if the input pattern is not detected
        state <= 0;
    end
end

// Fix: Handle the case where the ack signal is not asserted after done is asserted
always @(posedge clk) begin
    if (done && ~ack) begin
        // Fix: Reset the done signal if the ack signal is not asserted
        done <= 0;
    end
end

// Fix: Handle the reset signal
always @(posedge clk) begin
    if (reset) begin
        // Fix: Reset the state, delay, counter, remaining_time, counting, and done when reset is high
        state <= 0;
        delay <= 0;
        counter <= 0;
        remaining_time <= 0;
        counting <= 0;
        done <= 0;
    end
end

endmodule