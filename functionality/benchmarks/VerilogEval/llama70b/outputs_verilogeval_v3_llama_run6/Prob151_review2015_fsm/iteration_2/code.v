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
        next_state <= IDLE;
        shift_ena <= 1'b0; // Reset shift_ena
        counting <= 1'b0; // Reset counting
        done <= 1'b0; // Reset done
    end else if (state == IDLE) begin
        // Shift in the data bit
        pattern <= {pattern[2:0], data};
        if (pattern == 4'b1101) begin
            // Transition to the SHIFT state
            next_state <= SHIFT;
        end else begin
            // Remain in the IDLE state
            next_state <= IDLE;
        end
    end else begin
        // Update the state
        state <= next_state;
    end
end

// **Step 3: Implement the SHIFT state**
reg [3:0] shift_count;
reg internal_shift_ena; // Internal signal to drive shift_ena output
always @(posedge clk) begin
    if (state == SHIFT) begin
        // Assert the shift_ena output
        internal_shift_ena <= 1'b1; // Assign value to internal_shift_ena
        if (shift_count == 4'd3) begin
            // Transition to the COUNTING state
            next_state <= COUNTING;
            shift_count <= 4'd0;
        end else begin
            // Increment the shift count
            shift_count <= shift_count + 1'b1;
            next_state <= SHIFT;
        end
    end else begin
        // Deassert the shift_ena output
        internal_shift_ena <= 1'b0; // Assign value to internal_shift_ena
        shift_count <= 4'd0;
    end
end

// **Step 4: Implement the COUNTING state**
reg internal_counting; // Internal signal to drive counting output
always @(posedge clk) begin
    if (state == COUNTING) begin
        // Assert the counting output
        internal_counting <= 1'b1; // Assign value to internal_counting
        if (done_counting) begin
            // Transition to the DONE state
            next_state <= DONE;
        end else begin
            // Remain in the COUNTING state
            next_state <= COUNTING;
        end
    end else begin
        // Deassert the counting output
        internal_counting <= 1'b0; // Assign value to internal_counting
    end
end

// **Step 5: Implement the DONE state**
reg internal_done; // Internal signal to drive done output
always @(posedge clk) begin
    if (state == DONE) begin
        // Assert the done output
        internal_done <= 1'b1; // Assign value to internal_done
        if (ack) begin
            // Transition to the IDLE state
            next_state <= IDLE;
        end else begin
            // Remain in the DONE state
            next_state <= DONE;
        end
    end else begin
        // Deassert the done output
        internal_done <= 1'b0; // Assign value to internal_done
    end
end

// **Step 6: Implement the reset logic**
always @(posedge clk) begin
    if (reset) begin
        // Reset the state and next_state
        state <= IDLE;
        next_state <= IDLE;
    end
end

// **Step 7: Define the output logic**
// Assign values from internal signals to output signals
assign shift_ena = (state == SHIFT) ? 1'b1 : 1'b0; // Fix: Use state to drive shift_ena
assign counting = (state == COUNTING) ? 1'b1 : 1'b0; // Fix: Use state to drive counting
assign done = (state == DONE) ? 1'b1 : 1'b0; // Fix: Use state to drive done

endmodule