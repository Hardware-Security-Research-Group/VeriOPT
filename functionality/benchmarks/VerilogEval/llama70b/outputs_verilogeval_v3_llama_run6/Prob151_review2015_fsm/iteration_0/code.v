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

// **Step 1: Define the finite-state machine (FSM) states**
parameter IDLE = 2'b00;
parameter SHIFT = 2'b01;
parameter COUNTING = 2'b10;
parameter DONE = 2'b11;

reg [1:0] state, next_state;

// **Step 2: Implement the IDLE state**
reg [3:0] pattern;
always @(posedge clk) begin
    if (reset) begin
        // Reset the pattern and state
        pattern <= 4'b0000;
        state <= IDLE;
    end else if (state == IDLE) begin
        // Shift in the data bit
        pattern <= {pattern[2:0], data};
        if (pattern == 4'b1101) begin
            // Transition to the SHIFT state
            state <= SHIFT;
        end
    end
end

// **Step 3: Implement the SHIFT state**
reg [3:0] shift_count;
always @(posedge clk) begin
    if (state == SHIFT) begin
        // Assert the shift_ena output
        shift_ena <= 1'b1;
        if (shift_count == 4'd3) begin
            // Transition to the COUNTING state
            state <= COUNTING;
            shift_count <= 4'd0;
        end else begin
            // Increment the shift count
            shift_count <= shift_count + 1'b1;
        end
    end else begin
        // Deassert the shift_ena output
        shift_ena <= 1'b0;
        shift_count <= 4'd0;
    end
end

// **Step 4: Implement the COUNTING state**
always @(posedge clk) begin
    if (state == COUNTING) begin
        // Assert the counting output
        counting <= 1'b1;
        if (done_counting) begin
            // Transition to the DONE state
            state <= DONE;
        end
    end else begin
        // Deassert the counting output
        counting <= 1'b0;
    end
end

// **Step 5: Implement the DONE state**
always @(posedge clk) begin
    if (state == DONE) begin
        // Assert the done output
        done <= 1'b1;
        if (ack) begin
            // Transition to the IDLE state
            state <= IDLE;
        end
    end else begin
        // Deassert the done output
        done <= 1'b0;
    end
end

// **Step 6: Implement the reset logic**
always @(posedge clk) begin
    if (reset) begin
        // Reset the state
        state <= IDLE;
    end
end

// **Step 7: Define the output logic**
// Output logic is already defined in the above steps

// **Step 8: Define the input logic**
// Input logic is already defined in the above steps

endmodule