// Step 1: Declare the module and its ports
module TopModule(
    input clk,
    input reset,
    input data,
    output [3:0] count,
    output counting,
    output done,
    input ack
);

// Step 2: Define the state machine
parameter IDLE = 2'd0;
parameter SHIFT_IN_DELAY = 2'd1;
parameter COUNTING = 2'd2;
parameter DONE = 2'd3;

reg [1:0] state; // Current state of the state machine
reg [1:0] next_state; // Next state of the state machine

// Step 3: Implement the pattern detection
reg [3:0] data_shift; // Register to store the last 4 bits of the data input
always @(posedge clk) begin
    // Step 3a: Reset the data_shift register when the reset signal is asserted
    if (reset == 1'd1) begin
        data_shift <= 4'd0;
    end
    else begin
        // Step 3b: Shift in the data input
        data_shift <= {data_shift[2:0], data};
    end
end

// Step 4: Shift in the delay value
reg [3:0] delay; // Register to store the delay value
reg [2:0] delay_shift; // Register to store the shift count
always @(posedge clk) begin
    // Step 4a: Reset the delay register when the reset signal is asserted
    if (reset == 1'd1) begin
        delay <= 4'd0;
    end
    else if (state == SHIFT_IN_DELAY) begin
        // Step 4b: Shift in the delay value
        delay_shift <= delay_shift - 1'd1;
        if (delay_shift == 0) begin
            next_state <= COUNTING;
        end
    end
end
always @(posedge clk) begin
    // Step 4c: Detect the pattern 1101 and transition to SHIFT_IN_DELAY state
    if (state == IDLE && data_shift == 4'd13) begin
        next_state <= SHIFT_IN_DELAY;
        delay_shift <= 3'd4; // Initialize the shift count
    end
    else if (state == SHIFT_IN_DELAY) begin
        // Step 4d: Shift in the delay value
        delay <= {delay[2:0], data};
    end
end

// Step 5: Implement the counting logic
reg [11:0] count_reg; // Register to store the remaining count value
always @(posedge clk) begin
    // Step 5a: Reset the count_reg register when the reset signal is asserted
    if (reset == 1'd1) begin
        count_reg <= 12'd0;
    end
    else if (state == IDLE && data_shift == 4'd13) begin
        // Initialize count_reg with the correct value when the state machine transitions to the COUNTING state
        count_reg <= (delay + 1'd1) * 12'd1000;
        next_state <= COUNTING;
    end
    else if (state == COUNTING) begin
        // Step 5b: Decrement the remaining count value every 1000 clock cycles
        if (count_reg == 12'd0) begin
            next_state <= DONE;
        end
        else if (count_reg < 12'd1000) begin
            count_reg <= count_reg + 1'd1;
        end
        else begin
            count_reg <= count_reg - 12'd1000;
        end
    end
end

// Step 6: Implement the done logic
always @(posedge clk) begin
    // Step 6: Transition back to IDLE state when ack is asserted
    if (state == DONE && ack == 1'd1) begin
        next_state <= IDLE;
        // Reset the count_reg register when the state machine transitions from the COUNTING state to the DONE state
        count_reg <= 12'd0;
    end
end

// Step 7: Implement the reset logic
always @(posedge clk) begin
    // Step 7a: Reset the state machine to IDLE state when the reset signal is asserted
    if (reset == 1'd1) begin
        state <= IDLE;
        count_reg <= 12'd0;
        delay <= 4'd0;
        data_shift <= 4'd0;
        delay_shift <= 3'd0;
    end
    else begin
        state <= next_state;
    end
end

// Step 8: Implement the output logic
assign counting = (state == COUNTING) ? 1'd1 : 1'd0;
assign done = (state == DONE) ? 1'd1 : 1'd0;
// Fix: Assign the correct value to the count output
assign count = (state == COUNTING) ? (delay - (count_reg / 12'd1000)) : 4'd0;

endmodule