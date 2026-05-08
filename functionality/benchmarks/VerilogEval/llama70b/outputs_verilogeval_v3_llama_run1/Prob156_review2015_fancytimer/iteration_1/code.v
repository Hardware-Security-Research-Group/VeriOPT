module TopModule(
    input clk,
    input reset,
    input data,
    output reg [3:0] count,
    output reg counting,
    output reg done,
    input ack
);

// Step 1: Declare the module and its ports
// Define the width of the count output as 4 bits

// Step 2: Initialize the state machine
parameter idle = 2'd0, shift_in_delay = 2'd1, counting_state = 2'd2, done_state = 2'd3;
reg [1:0] state;
reg [3:0] delay;
reg [3:0] data_reg;
reg [11:0] counter;
reg [3:0] count_reg;

// Step 3: Detect the input pattern (1101)
always @(posedge clk or posedge reset) begin
    if (reset) begin
        // Initialize the state machine to the idle state
        state <= idle;
        data_reg <= 4'd0;
    end else if (state == idle) begin
        // Shift in the input data
        data_reg <= {data_reg[2:0], data};
        if (data_reg == 4'd13) begin
            // If the pattern is detected, transition to the shift_in_delay state
            state <= shift_in_delay;
            delay <= 4'd0;
        end
    end
end

// Step 4: Shift in the delay bits
always @(posedge clk or posedge reset) begin
    if (reset) begin
        // Reset the delay register
        delay <= 4'd0;
    end else if (state == shift_in_delay) begin
        // Shift in the next 4 bits of the input data, most-significant-bit first
        delay <= {data, delay[3:1]};
        if (delay[3] == 1'd1) begin
            // Transition to the counting state
            state <= counting_state;
            // Fix: Reset the counter to the correct value when transitioning to the counting state
            counter <= (delay + 1'd1) * 12'd1000;
            count_reg <= delay;
        end
    end
end

// Step 5: Start counting
always @(posedge clk or posedge reset) begin
    if (reset) begin
        // Reset the counter
        counter <= 12'd0;
    end else if (state == counting_state) begin
        // Fix: Decrement the counter every clock cycle
        counter <= counter - 1'd1;
        counting <= 1'd1;
        if (counter == 12'd0) begin
            // Transition to the done state
            state <= done_state;
            // Fix: Set the 'done' signal to 1 when the counter reaches 0
            done <= 1'd1;
        end
    end else begin
        // Fix: Reset the 'counting' signal to 0 when not in the counting state
        counting <= 1'd0;
    end
end

// Step 6: Count down the remaining time
always @(posedge clk) begin
    if (state == counting_state) begin
        // Fix: Set the 'count' signal to the correct value
        count <= count_reg;
        // Decrement the count_reg every 1000 cycles
        if (counter < 12'd1000) begin
            count_reg <= count_reg - 1'd1;
        end
    end else begin
        // Fix: Reset the 'count' signal to 0 when not in the counting state
        count <= 4'd0;
    end
end

// Step 7: Assert done and wait for ack
always @(posedge clk) begin
    if (state == done_state) begin
        // Fix: Wait for ack before resetting the state machine
        if (ack == 1'd1) begin
            // Reset the state machine
            state <= idle;
            // Fix: Reset the 'done' signal when ack is 1
            done <= 1'd0;
        end
    end
end

endmodule