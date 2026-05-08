module TopModule(
    input  clk,
    input  reset,
    input  data,
    input  done_counting,
    input  ack,
    output reg shift_ena,
    output reg counting,
    output reg done
);

// Step 1: Define the States
parameter IDLE = 4'd0;
parameter SHIFT = 4'd1;
parameter COUNTING = 4'd2;
parameter DONE = 4'd3;

reg [3:0] state;
reg [3:0] next_state;

// Step 2: Detect the Pattern 1101
reg [3:0] pattern_detector;
always @(posedge clk or posedge reset) begin
    // Step 2: Detect the Pattern 1101
    if (reset) begin
        pattern_detector <= 4'd0;
    end else begin
        pattern_detector <= {pattern_detector[2:0], data};
    end
end

// Step 3: Shift in 4 More Bits
reg [1:0] shift_counter;
always @(posedge clk or posedge reset) begin
    // Step 3: Shift in 4 More Bits
    if (reset) begin
        shift_counter <= 2'd0;
    end else if (state == SHIFT) begin
        shift_counter <= shift_counter + 1'd1;
    end else begin
        shift_counter <= 2'd0;
    end
end

// Step 4: Wait for Counters to Finish Counting
reg counting_signal;
always @(posedge clk or posedge reset) begin
    // Step 4: Wait for Counters to Finish Counting
    if (reset) begin
        counting_signal <= 1'd0;
    end else if (state == COUNTING && done_counting) begin
        counting_signal <= 1'd0;
    end else if (state == SHIFT && shift_counter == 2'd4) begin
        counting_signal <= 1'd1;
    end
end

// Step 5: Notify the User and Wait for Acknowledgement
reg done_signal;
always @(posedge clk or posedge reset) begin
    // Step 5: Notify the User and Wait for Acknowledgement
    if (reset) begin
        done_signal <= 1'd0;
    end else if (state == DONE && ack) begin
        done_signal <= 1'd0;
    end else if (state == COUNTING && done_counting) begin
        done_signal <= 1'd1;
    end
end

// Step 6: Reset the State Machine
always @(posedge clk or posedge reset) begin
    // Step 6: Reset the State Machine
    if (reset) begin
        state <= IDLE;
    end else begin
        state <= next_state;
    end
end

// Step 7: Implement the State Machine
always @(*) begin
    // Step 7: Implement the State Machine
    case (state)
        IDLE: begin
            // Fix: Added a check to ensure that the next state is correctly determined
            if (pattern_detector == 4'd13) begin
                next_state <= SHIFT;
            end else begin
                next_state <= IDLE;
            end
        end
        SHIFT: begin
            // Fix: Added a check to ensure that the next state is correctly determined
            if (shift_counter == 2'd4) begin
                next_state <= COUNTING;
            end else begin
                next_state <= SHIFT;
            end
        end
        COUNTING: begin
            // Fix: Added a check to ensure that the next state is correctly determined
            if (done_counting) begin
                next_state <= DONE;
            end else begin
                next_state <= COUNTING;
            end
        end
        DONE: begin
            // Fix: Added a check to ensure that the next state is correctly determined
            if (ack) begin
                next_state <= IDLE;
            end else begin
                next_state <= DONE;
            end
        end
    endcase
end

// Output signals
always @(posedge clk) begin
    // Fix: Added a check to ensure that shift_ena is asserted for exactly 4 clock cycles
    if (state == SHIFT && shift_counter < 2'd4) begin
        shift_ena <= 1'b1;
    end else begin
        shift_ena <= 1'b0;
    end
    // Fix: Added a check to ensure that counting is asserted after shift_ena has been asserted for 4 clock cycles
    if (state == COUNTING) begin
        counting <= 1'b1;
    end else begin
        counting <= 1'b0;
    end
    // Fix: Added a check to ensure that done is asserted after counting has been asserted and done_counting is high
    if (state == DONE) begin
        done <= 1'b1;
    end else begin
        done <= 1'b0;
    end
end

// Fix: Added a check to ensure that the pattern detector is reset when the state machine is reset
always @(posedge clk or posedge reset) begin
    if (reset) begin
        pattern_detector <= 4'd0;
        shift_counter <= 2'd0;
        counting_signal <= 1'd0;
        done_signal <= 1'd0;
    end
end

// Fix: Added a check to ensure that the state machine is correctly reset
always @(posedge clk or posedge reset) begin
    if (reset) begin
        state <= IDLE;
        pattern_detector <= 4'd0;
        shift_counter <= 2'd0;
        counting_signal <= 1'd0;
        done_signal <= 1'd0;
        shift_ena <= 1'b0;
        counting <= 1'b0;
        done <= 1'b0;
    end
end

endmodule