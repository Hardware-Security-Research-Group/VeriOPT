module TopModule(
    input  clk,
    input  reset,
    input  data,
    input  done_counting,
    input  ack,
    output shift_ena,
    output counting,
    output done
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
            if (pattern_detector == 4'd13) begin
                next_state <= SHIFT;
            end else begin
                next_state <= IDLE;
            end
        end
        SHIFT: begin
            if (shift_counter == 2'd4) begin
                next_state <= COUNTING;
            end else begin
                next_state <= SHIFT;
            end
        end
        COUNTING: begin
            if (done_counting) begin
                next_state <= DONE;
            end else begin
                next_state <= COUNTING;
            end
        end
        DONE: begin
            if (ack) begin
                next_state <= IDLE;
            end else begin
                next_state <= DONE;
            end
        end
    endcase
end

// Output signals
assign shift_ena = (state == SHIFT);
assign counting = counting_signal;
assign done = done_signal;

endmodule