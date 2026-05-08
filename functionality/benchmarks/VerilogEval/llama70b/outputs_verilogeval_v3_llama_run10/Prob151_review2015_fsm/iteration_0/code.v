// Step 1: Define the Module Interface
module TopModule(
    input clk,
    input reset,
    input data,
    input done_counting,
    input ack,
    output reg shift_ena,
    output reg counting,
    output reg done
);

// Step 2: Determine the States of the Finite-State Machine
parameter IDLE = 4'd0;
parameter SHIFT = 4'd1;
parameter COUNTING = 4'd2;
parameter DONE = 4'd3;

reg [3:0] state;
reg [3:0] next_state;

// Step 3: Implement the State Transition Logic
always @(posedge clk or posedge reset) begin
    // Step 3: Implement the reset logic
    if (reset) begin
        state <= IDLE; // Reset to IDLE state
    end else begin
        // Step 3: Implement the state transition logic
        case (state)
            IDLE: begin
                // Check for start sequence (1101)
                if (data == 1'b1 && $past(data, 1) == 1'b1 && $past(data, 2) == 1'b0 && $past(data, 3) == 1'b1) begin
                    next_state <= SHIFT; // Transition to SHIFT state
                end else begin
                    next_state <= IDLE; // Stay in IDLE state
                end
            end
            SHIFT: begin
                // Shift in 4 more bits
                if ($past(shift_ena, 1) == 1'b1 && $past(shift_ena, 2) == 1'b1 && $past(shift_ena, 3) == 1'b1 && $past(shift_ena, 4) == 1'b1) begin
                    next_state <= COUNTING; // Transition to COUNTING state
                end else begin
                    next_state <= SHIFT; // Stay in SHIFT state
                end
            end
            COUNTING: begin
                // Wait for counters to finish counting
                if (done_counting) begin
                    next_state <= DONE; // Transition to DONE state
                end else begin
                    next_state <= COUNTING; // Stay in COUNTING state
                end
            end
            DONE: begin
                // Wait for user acknowledgement
                if (ack) begin
                    next_state <= IDLE; // Transition to IDLE state
                end else begin
                    next_state <= DONE; // Stay in DONE state
                end
            end
        endcase
        state <= next_state;
    end
end

// Step 4: Implement the Output Logic
always @(posedge clk) begin
    // Step 4: Implement the output logic for shift_ena
    case (state)
        IDLE: shift_ena <= 1'b0;
        SHIFT: shift_ena <= 1'b1;
        COUNTING: shift_ena <= 1'b0;
        DONE: shift_ena <= 1'b0;
    endcase
    
    // Step 4: Implement the output logic for counting
    case (state)
        IDLE: counting <= 1'b0;
        SHIFT: counting <= 1'b0;
        COUNTING: counting <= 1'b1;
        DONE: counting <= 1'b0;
    endcase
    
    // Step 4: Implement the output logic for done
    case (state)
        IDLE: done <= 1'b0;
        SHIFT: done <= 1'b0;
        COUNTING: done <= 1'b0;
        DONE: done <= 1'b1;
    endcase
end

endmodule