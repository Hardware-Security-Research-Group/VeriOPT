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

// Step 1: Declare the module and its interfaces
// Module TopModule declared with input and output ports

// Step 2: Define the states of the finite-state machine
parameter IDLE = 2'd0;
parameter SHIFT = 2'd1;
parameter COUNTING = 2'd2;
parameter DONE = 2'd3;

reg [1:0] state, next_state;
reg [3:0] shift_counter; // counter to shift in 4 more bits
reg [3:0] pattern_detector; // register to detect the 1101 pattern

// Step 3: Implement the state transition logic
always @(posedge clk or posedge reset) begin
    if (reset) begin
        // Step 5: Implement the reset logic
        state <= IDLE;
        pattern_detector <= 4'd0;
        shift_counter <= 4'd0;
    end else begin
        state <= next_state;
        pattern_detector <= {data, pattern_detector[3:1]}; // shift in the data bit
        if (state == SHIFT) begin
            // Step 4: Implement the output logic for the SHIFT state
            if (shift_counter == 4'd0) begin
                shift_ena <= 1'b1;
            end else begin
                shift_ena <= 1'b0;
            end
            shift_counter <= shift_counter + 1'b1;
        end else begin
            shift_ena <= 1'b0;
            shift_counter <= 4'd0;
        end
    end
end

// Step 4: Implement the output logic
always @(*) begin
    case (state)
        IDLE: begin
            // Step 3: Implement the state transition logic
            if (pattern_detector == 4'd13) begin // 1101 pattern detected
                next_state <= SHIFT;
                counting <= 1'b0;
                done <= 1'b0;
            end else begin
                next_state <= IDLE;
                counting <= 1'b0;
                done <= 1'b0;
            end
        end
        SHIFT: begin
            // Step 3: Implement the state transition logic
            if (shift_counter == 4'd4) begin
                next_state <= COUNTING;
                counting <= 1'b1;
                done <= 1'b0;
            end else begin
                next_state <= SHIFT;
                counting <= 1'b0;
                done <= 1'b0;
            end
        end
        COUNTING: begin
            // Step 3: Implement the state transition logic
            if (done_counting) begin
                next_state <= DONE;
                counting <= 1'b0;
                done <= 1'b1;
            end else begin
                next_state <= COUNTING;
                counting <= 1'b1;
                done <= 1'b0;
            end
        end
        DONE: begin
            // Step 3: Implement the state transition logic
            if (ack) begin
                next_state <= IDLE;
                counting <= 1'b0;
                done <= 1'b0;
            end else begin
                next_state <= DONE;
                counting <= 1'b0;
                done <= 1'b1;
            end
        end
    endcase
end

// Step 6: Implement the pattern detection logic
// Pattern detection logic is implemented using the pattern_detector register

endmodule